$ErrorActionPreference = 'Stop'
$siteRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8765
$allowedFiles = @{
    'index.html' = 'text/html; charset=utf-8'
    'youtube-link-manager.html' = 'text/html; charset=utf-8'
    'song-start-manager.html' = 'text/html; charset=utf-8'
    'bpm-database-editor.html' = 'text/html; charset=utf-8'
    'database.js' = 'application/javascript; charset=utf-8'
    'tsukuyomi-database.js' = 'application/javascript; charset=utf-8'
    'the-binary-database.js' = 'application/javascript; charset=utf-8'
    'the-binary-database-20261216.js' = 'application/javascript; charset=utf-8'
    'vocal-assignment.html' = 'text/html; charset=utf-8'
    'vocal-part-editor.html' = 'text/html; charset=utf-8'
    'vocal-database.js' = 'application/javascript; charset=utf-8'
    'beat-offset-database.js' = 'application/javascript; charset=utf-8'
    'youtube-link-database.js' = 'application/javascript; charset=utf-8'
}
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add("http://localhost:$port/")
try {
    $listener.Start()
} catch {
    Write-Host "localhost:$port 주소를 열지 못했습니다. 이미 사용 중인지 확인해 주세요." -ForegroundColor Red
    Write-Host $_.Exception.Message
    Read-Host 'Enter 키를 누르면 닫힙니다'
    exit 1
}
Write-Host "박자 맞추기 사이트: http://localhost:$port/" -ForegroundColor Green
Write-Host '이 창을 열어 두면 사이트를 사용할 수 있습니다. Ctrl+C를 누르면 서버가 종료됩니다.'
Start-Process "http://localhost:$port/"
try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $requestPath = [Uri]::UnescapeDataString($context.Request.Url.AbsolutePath).TrimStart('/')
        if ([string]::IsNullOrEmpty($requestPath)) { $requestPath = 'index.html' }
        if ($allowedFiles.ContainsKey($requestPath)) {
            $filePath = Join-Path $siteRoot $requestPath
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $context.Response.StatusCode = 200
            $context.Response.ContentType = $allowedFiles[$requestPath]
            $context.Response.Headers['Referrer-Policy'] = 'strict-origin-when-cross-origin'
            $context.Response.Headers['Cache-Control'] = 'no-store'
            $context.Response.ContentLength64 = $bytes.Length
            $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $context.Response.StatusCode = 404
        }
        $context.Response.Close()
    }
} finally {
    $listener.Stop()
    $listener.Close()
}

