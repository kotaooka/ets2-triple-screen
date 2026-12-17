param([string]$Then, [string]$Process = 'eurotrucks2', [string]$Folder, [int]$WaitSeconds = 600, [int]$SettleSeconds = 30, [int]$GoneSeconds = 5, [string]$Language = (Get-UICulture).Name)
$version = '1.0.0'
$texts = if ($Language -like 'ja*') {
  @{
    NoConfig = 'ETS2 の設定ファイル（config.cfg）がありません。ETS2 を一度起動してから、もう一度試してください。'
    Fullscreen = 'ETS2 の設定で、フルスクリーンをオフにしてください。'
    Resolution = 'ETS2 の解像度（{0}）を、全画面の合計（{1}）にしてください。'
    NotMoved = 'ウィンドウの位置は変えません。'
    Waiting = 'ETS2 の起動を待っています。'
    Exited = 'ETS2 が終了しました。'
    MoveFailed = 'ETS2 のウィンドウを動かせませんでした。'
    Done = 'ETS2 を全画面（{0}）に合わせました。'
    NotFound = 'ETS2 のウィンドウが見つかりませんでした。'
  }
} else {
  @{
    NoConfig = 'The ETS2 settings file (config.cfg) was not found. Start ETS2 once, then try again.'
    Fullscreen = 'Turn off Fullscreen in the ETS2 graphics options.'
    Resolution = 'Set the ETS2 resolution ({0}) to the total size of all your screens ({1}).'
    NotMoved = 'The window was not moved.'
    Waiting = 'Waiting for ETS2 to start.'
    Exited = 'ETS2 has closed.'
    MoveFailed = 'The ETS2 window could not be moved.'
    Done = 'ETS2 now covers all screens ({0}).'
    NotFound = 'The ETS2 window was not found.'
  }
}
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
"ETS2 Triple Screen $version"
[void][Win]::SetProcessDpiAwarenessContext([IntPtr](-4))
$x, $y, $w, $h = 76, 77, 78, 79 | ForEach-Object { [Win]::GetSystemMetrics($_) }
if (-not $Folder) { $Folder = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Euro Truck Simulator 2' }
$config = Join-Path $Folder 'config.cfg'
if (-not (Test-Path -LiteralPath $config)) {
  $texts.NoConfig
  exit 1
}
$settings = @{}
foreach ($line in Get-Content -LiteralPath $config) {
  if ($line -match '^uset (r_\w+) "([^"]*)"') { $settings[$Matches[1]] = $Matches[2] }
}
$problem = if ($settings.r_fullscreen -ne '0') { $texts.Fullscreen }
elseif ("$($settings.r_mode_width)x$($settings.r_mode_height)" -ne "${w}x${h}") {
  $texts.Resolution -f "$($settings.r_mode_width)x$($settings.r_mode_height)", "${w}x${h}"
}

if (-not (Get-Process $Process -ErrorAction SilentlyContinue)) {
  if ($Then) { Start-Process -FilePath $Then } else { Start-Process 'steam://rungameid/227300' }
  $texts.Waiting
}
if ($problem) {
  $problem
  $texts.NotMoved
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
    $texts.Exited
    exit
  }
  $window = ($game | Where-Object MainWindowHandle -ne 0 | Select-Object -First 1).MainWindowHandle
  $rect = New-Object Win+Rect
  if ($window -and -not [Win]::IsIconic($window) -and [Win]::GetWindowRect($window, [ref]$rect) -and $rect.Right - $rect.Left -ge 1000) {
    $placed = $rect.Left -eq $x -and $rect.Top -eq $y -and $rect.Right - $rect.Left -eq $w -and $rect.Bottom - $rect.Top -eq $h
    if (-not $placed) {
      $settled = $null
      if (-not [Win]::SetWindowPos($window, [IntPtr]::Zero, $x, $y, $w, $h, $noZOrder -bor $noActivate)) {
        $texts.MoveFailed
        exit 1
      }
    } elseif (-not $settled) {
      $settled = Get-Date
    } elseif (((Get-Date) - $settled).TotalSeconds -ge $SettleSeconds) {
      $texts.Done -f "${w}x${h}"
      exit
    }
  }
  Start-Sleep -Milliseconds 500
}
$texts.NotFound
exit 1
