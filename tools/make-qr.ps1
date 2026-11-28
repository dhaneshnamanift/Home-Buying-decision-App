# Generates QR codes for the live demo link, with no external libraries.
# Usage: powershell -ExecutionPolicy Bypass -File tools/make-qr.ps1 [-Url <link>]
# Output: assets/qr-code.png (plain) and assets/qr-card.png (with title and link)
param([string]$Url = 'https://home-buying-decision-app-app.vercel.app')

$cs = @'
using System; using System.Collections.Generic; using System.Text;
public static class MiniQr {
  // Byte mode, error-correction level M, versions 2-6 (enough for links up to ~100 chars)
  static readonly int[] DataCw = { 0, 16, 28, 44, 64, 86, 108 };
  static readonly int[] EcPerBlock = { 0, 10, 16, 26, 18, 24, 16 };
  static readonly int[] Blocks = { 0, 1, 1, 1, 2, 2, 4 };
  static readonly int[][] Align = { null, new int[0], new[]{6,18}, new[]{6,22}, new[]{6,26}, new[]{6,30}, new[]{6,34} };
  static int Mul(int x, int y) { int z = 0; for (int i = 7; i >= 0; i--) { z = (z << 1) ^ ((z >> 7) * 0x11D); z ^= ((y >> i) & 1) * x; } return z & 0xFF; }
  static int[] Divisor(int d) { var r = new int[d]; r[d - 1] = 1; int root = 1; for (int i = 0; i < d; i++) { for (int j = 0; j < d; j++) { r[j] = Mul(r[j], root); if (j + 1 < d) r[j] ^= r[j + 1]; } root = Mul(root, 2); } return r; }
  static int[] Rem(int[] data, int[] div) { var r = new int[div.Length]; foreach (int b in data) { int f = b ^ r[0]; Array.Copy(r, 1, r, 0, r.Length - 1); r[r.Length - 1] = 0; for (int i = 0; i < r.Length; i++) r[i] ^= Mul(div[i], f); } return r; }
  public static bool[,] Encode(string text) {
    byte[] bytes = Encoding.UTF8.GetBytes(text);
    int ver = 2; while (ver <= 6 && 4 + 8 + bytes.Length * 8 > DataCw[ver] * 8) ver++;
    if (ver > 6) throw new Exception("Text too long for this encoder");
    var bits = new List<bool>();
    Action<int, int> put = (v, n) => { for (int i = n - 1; i >= 0; i--) bits.Add(((v >> i) & 1) == 1); };
    put(4, 4); put(bytes.Length, 8); foreach (byte b in bytes) put(b, 8);
    int cap = DataCw[ver] * 8; put(0, Math.Min(4, cap - bits.Count)); while (bits.Count % 8 != 0) bits.Add(false);
    var data = new List<int>(); for (int i = 0; i < bits.Count; i += 8) { int v = 0; for (int j = 0; j < 8; j++) v = (v << 1) | (bits[i + j] ? 1 : 0); data.Add(v); }
    for (int p = 0; data.Count < DataCw[ver]; p++) data.Add(p % 2 == 0 ? 0xEC : 0x11);
    int nb = Blocks[ver], per = DataCw[ver] / nb, ec = EcPerBlock[ver]; var div = Divisor(ec);
    var dBlocks = new List<int[]>(); var eBlocks = new List<int[]>();
    for (int b = 0; b < nb; b++) { var blk = data.GetRange(b * per, per).ToArray(); dBlocks.Add(blk); eBlocks.Add(Rem(blk, div)); }
    var cw = new List<int>(); for (int i = 0; i < per; i++) foreach (var blk in dBlocks) cw.Add(blk[i]); for (int i = 0; i < ec; i++) foreach (var blk in eBlocks) cw.Add(blk[i]);
    int size = ver * 4 + 17; var m = new bool[size, size]; var fn = new bool[size, size];
    Action<int, int, bool> set = (x, y, v) => { m[y, x] = v; fn[y, x] = true; };
    for (int i = 0; i < size; i++) { set(6, i, i % 2 == 0); set(i, 6, i % 2 == 0); }
    foreach (var c in new[] { new[]{3,3}, new[]{size-4,3}, new[]{3,size-4} })
      for (int dy = -4; dy <= 4; dy++) for (int dx = -4; dx <= 4; dx++) { int x = c[0] + dx, y = c[1] + dy; if (x < 0 || y < 0 || x >= size || y >= size) continue; int d = Math.Max(Math.Abs(dx), Math.Abs(dy)); set(x, y, d != 2 && d != 4); }
    var al = Align[ver]; foreach (int ay in al) foreach (int ax in al) { if ((ax == 6 && ay == 6) || (ax == 6 && ay == al[al.Length - 1]) || (ay == 6 && ax == al[al.Length - 1])) continue; for (int dy = -2; dy <= 2; dy++) for (int dx = -2; dx <= 2; dx++) set(ax + dx, ay + dy, Math.Max(Math.Abs(dx), Math.Abs(dy)) != 1); }
    Action<int> format = mask => { int d = (0 << 3) | mask; int r = d; for (int i = 0; i < 10; i++) r = (r << 1) ^ ((r >> 9) * 0x537); int fb = ((d << 10) | r) ^ 0x5412;
      Func<int, bool> g = i => ((fb >> i) & 1) == 1;
      for (int i = 0; i <= 5; i++) set(8, i, g(i)); set(8, 7, g(6)); set(8, 8, g(7)); set(7, 8, g(8)); for (int i = 9; i < 15; i++) set(14 - i, 8, g(i));
      for (int i = 0; i < 8; i++) set(size - 1 - i, 8, g(i)); for (int i = 8; i < 15; i++) set(8, size - 15 + i, g(i)); set(8, size - 8, true); };
    format(0);
    int k = 0, total = cw.Count * 8;
    for (int right = size - 1; right >= 1; right -= 2) { if (right == 6) right = 5;
      for (int vert = 0; vert < size; vert++) for (int j = 0; j < 2; j++) { int x = right - j; bool up = ((right + 1) & 2) == 0; int y = up ? size - 1 - vert : vert;
        if (!fn[y, x] && k < total) { m[y, x] = ((cw[k >> 3] >> (7 - (k & 7))) & 1) == 1; k++; } } }
    Func<int, int, int, bool> mk = (msk, x, y) => { switch (msk) { case 0: return (x + y) % 2 == 0; case 1: return y % 2 == 0; case 2: return x % 3 == 0; case 3: return (x + y) % 3 == 0; case 4: return (x / 3 + y / 2) % 2 == 0; case 5: return x * y % 2 + x * y % 3 == 0; case 6: return (x * y % 2 + x * y % 3) % 2 == 0; default: return ((x + y) % 2 + x * y % 3) % 2 == 0; } };
    int best = 0; long bestScore = long.MaxValue; var baseM = (bool[,])m.Clone();
    for (int msk = 0; msk < 8; msk++) {
      for (int y = 0; y < size; y++) for (int x = 0; x < size; x++) m[y, x] = fn[y, x] ? m[y, x] : baseM[y, x] ^ mk(msk, x, y);
      format(msk); long s = Penalty(m, size); if (s < bestScore) { bestScore = s; best = msk; } }
    for (int y = 0; y < size; y++) for (int x = 0; x < size; x++) m[y, x] = fn[y, x] ? m[y, x] : baseM[y, x] ^ mk(best, x, y);
    format(best); return m;
  }
  static long Penalty(bool[,] m, int n) { long s = 0; int dark = 0;
    for (int y = 0; y < n; y++) { int run = 1; for (int x = 1; x < n; x++) { if (m[y, x] == m[y, x - 1]) { run++; if (run == 5) s += 3; else if (run > 5) s++; } else run = 1; } }
    for (int x = 0; x < n; x++) { int run = 1; for (int y = 1; y < n; y++) { if (m[y, x] == m[y - 1, x]) { run++; if (run == 5) s += 3; else if (run > 5) s++; } else run = 1; } }
    for (int y = 0; y < n - 1; y++) for (int x = 0; x < n - 1; x++) { bool c = m[y, x]; if (c == m[y, x + 1] && c == m[y + 1, x] && c == m[y + 1, x + 1]) s += 3; }
    for (int y = 0; y < n; y++) for (int x = 0; x < n; x++) if (m[y, x]) dark++;
    s += (Math.Abs(dark * 20 - n * n * 10) / (n * n)) * 10; return s; }
}
'@
Add-Type -TypeDefinition $cs -ReferencedAssemblies System.Drawing -ErrorAction Stop
Add-Type -AssemblyName System.Drawing
$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $root 'assets'; New-Item -ItemType Directory -Force $out | Out-Null
$m = [MiniQr]::Encode($Url); $n = $m.GetLength(0)
$ink = [System.Drawing.Color]::FromArgb(28, 29, 26)

function Draw-Qr($g, $ox, $oy, $px) { $prev = $g.SmoothingMode; $g.SmoothingMode = 'None'; $g.PixelOffsetMode = 'Half'; $b = New-Object System.Drawing.SolidBrush $ink; for ($y = 0; $y -lt $n; $y++) { for ($x = 0; $x -lt $n; $x++) { if ($m[$y, $x]) { $g.FillRectangle($b, $ox + $x * $px, $oy + $y * $px, $px, $px) } } }; $b.Dispose(); $g.SmoothingMode = $prev; $g.PixelOffsetMode = 'Default' }

# Plain QR: 4-module quiet zone
$px = 24; $side = ($n + 8) * $px
$bmp = New-Object System.Drawing.Bitmap $side, $side; $g = [System.Drawing.Graphics]::FromImage($bmp)
$g.Clear([System.Drawing.Color]::White); Draw-Qr $g (4 * $px) (4 * $px) $px; $g.Dispose()
$bmp.Save((Join-Path $out 'qr-code.png'), [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()

# Card: QR on white inside a soft grey rounded panel, title and link underneath
$W = 1000; $H = 1240; $card = New-Object System.Drawing.Bitmap $W, $H; $g = [System.Drawing.Graphics]::FromImage($card)
$g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'; $g.Clear([System.Drawing.Color]::White)
$panel = New-Object System.Drawing.Drawing2D.GraphicsPath; $r = 96; $bx = 40; $by = 40; $bw = $W - 80; $bh = 940
$panel.AddArc($bx, $by, $r, $r, 180, 90); $panel.AddArc($bx + $bw - $r, $by, $r, $r, 270, 90); $panel.AddArc($bx + $bw - $r, $by + $bh - $r, $r, $r, 0, 90); $panel.AddArc($bx, $by + $bh - $r, $r, $r, 90, 90); $panel.CloseFigure()
$g.FillPath((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(245, 245, 242))), $panel)
$qpx = [Math]::Floor(760 / ($n + 8)); $qs = ($n + 8) * $qpx; $qx = [int](($W - $qs) / 2); $qy = 40 + [int](($bh - $qs) / 2)
$g.FillRectangle([System.Drawing.Brushes]::White, $qx, $qy, $qs, $qs); Draw-Qr $g ($qx + 4 * $qpx) ($qy + 4 * $qpx) $qpx
$fmt = New-Object System.Drawing.StringFormat; $fmt.Alignment = 'Center'
$g.DrawString('Nestwise', (New-Object System.Drawing.Font('Segoe UI', 30, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $ink), (New-Object System.Drawing.RectangleF(0, 1010, $W, 60)), $fmt)
$muted = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(107, 110, 102))
$g.DrawString(($Url -replace '^https://', ''), (New-Object System.Drawing.Font('Segoe UI', 17)), $muted, (New-Object System.Drawing.RectangleF(0, 1080, $W, 40)), $fmt)
$g.DrawString('Find less. Know more. Decide better.  Scan to open the live prototype', (New-Object System.Drawing.Font('Segoe UI', 14)), $muted, (New-Object System.Drawing.RectangleF(0, 1130, $W, 40)), $fmt)
$g.Dispose(); $card.Save((Join-Path $out 'qr-card.png'), [System.Drawing.Imaging.ImageFormat]::Png); $card.Dispose()
"QR version: $(($n - 17) / 4) ($n x $n modules), level M, link: $Url"
"Saved: $(Join-Path $out 'qr-code.png')"
"Saved: $(Join-Path $out 'qr-card.png')"
