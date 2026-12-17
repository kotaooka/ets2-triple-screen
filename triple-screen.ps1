param([string]$Then, [string]$Process = 'eurotrucks2', [string]$Folder, [int]$WaitSeconds = 600, [int]$SettleSeconds = 30, [int]$GoneSeconds = 5)
Add-Type @'
using System;
using System.Runtime.InteropServices;
public static class Win {
  [StructLayout(LayoutKind.Sequential)] public struct Rect { public int Left, Top, Right, Bottom; }
  [DllImport("user32.dll")] public static extern bool SetProcessDpiAwarenessContext(IntPtr value);
  [DllImport("user32.dll")] public static extern int GetSystemMetrics(int index);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr window, out Rect rect);
  [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr window);
  [DllImport("user32.dll", SetLastError = true)] public static extern bool SetWindowPos(IntPtr window, IntPtr after, int x, int y, int w, int h, uint flags);
}
'@
[Console]::OutputEncoding = [Text.Encoding]::UTF8
[void][Win]::SetProcessDpiAwarenessContext([IntPtr](-4))
$x, $y, $w, $h = 76, 77, 78, 79 | ForEach-Object { [Win]::GetSystemMetrics($_) }
if (-not $Folder) { $Folder = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Euro Truck Simulator 2' }
$config = Join-Path $Folder 'config.cfg'
if (-not (Test-Path -LiteralPath $config)) {
  'ETS2 の設定ファイル（config.cfg）がありません。ETS2 を一度起動してから、もう一度試してください。'
  exit 1
}
$settings = @{}
foreach ($line in Get-Content -LiteralPath $config) {
  if ($line -match '^uset (r_\w+) "([^"]*)"') { $settings[$Matches[1]] = $Matches[2] }
}
$problem = if ($settings.r_fullscreen -ne '0') { 'ETS2 の設定で、フルスクリーンをオフにしてください。' }
elseif ("$($settings.r_mode_width)x$($settings.r_mode_height)" -ne "${w}x${h}") {
  "ETS2 の解像度（$($settings.r_mode_width)x$($settings.r_mode_height)）を、全画面の合計（${w}x${h}）にしてください。"
}

if (-not (Get-Process $Process -ErrorAction SilentlyContinue)) {
  if ($Then) { Start-Process -FilePath $Then } else { Start-Process 'steam://rungameid/227300' }
  'ETS2 の起動を待っています。'
}
if ($problem) {
  $problem
  'ウィンドウの位置は変えません。'
  exit 1
}

$noZOrder, $noActivate = 0x4, 0x10
$deadline = (Get-Date).AddSeconds($WaitSeconds)
$settled = $null
$lastSeen = $null
while ((Get-Date) -lt $deadline) {
  $game = Get-Process $Process -ErrorAction SilentlyContinue
  if ($game) {
    $lastSeen = Get-Date
  } elseif ($lastSeen -and ((Get-Date) - $lastSeen).TotalSeconds -ge $GoneSeconds) {
    'ETS2 が終了しました。'
    exit
  }
  $window = ($game | Where-Object MainWindowHandle -ne 0 | Select-Object -First 1).MainWindowHandle
  $rect = New-Object Win+Rect
  if ($window -and -not [Win]::IsIconic($window) -and [Win]::GetWindowRect($window, [ref]$rect) -and $rect.Right - $rect.Left -ge 1000) {
    $placed = $rect.Left -eq $x -and $rect.Top -eq $y -and $rect.Right - $rect.Left -eq $w -and $rect.Bottom - $rect.Top -eq $h
    if (-not $placed) {
      $settled = $null
      if (-not [Win]::SetWindowPos($window, [IntPtr]::Zero, $x, $y, $w, $h, $noZOrder -bor $noActivate)) {
        'ETS2 のウィンドウを動かせませんでした。'
        exit 1
      }
    } elseif (-not $settled) {
      $settled = Get-Date
    } elseif (((Get-Date) - $settled).TotalSeconds -ge $SettleSeconds) {
      "ETS2 を全画面（${w}x${h}）に合わせました。"
      exit
    }
  }
  Start-Sleep -Milliseconds 500
}
'ETS2 のウィンドウが見つかりませんでした。'
exit 1
