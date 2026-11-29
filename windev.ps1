# Runs the latest beta/development build of WinUtil-MAX from the rolling 'beta' pre-release
$prevProgress = $ProgressPreference
$ProgressPreference = 'SilentlyContinue'
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $uri = "https://github.com/R-Rinku/winutil-max/releases/download/beta/winutil.ps1"
    $wc = New-Object System.Net.WebClient
    $wc.Encoding = [System.Text.Encoding]::UTF8
    $script = $wc.DownloadString($uri)
    $wc.Dispose()
    Invoke-Expression $script
} finally {
    $ProgressPreference = $prevProgress
}
