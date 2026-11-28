Write-Host "========== svchost ==========="
Write-Host ""
$threads_svchost = (Get-Process -ProcessName "svchost").Threads.Count
Write-Host "Total threads: $threads_svchost"
Write-Host ""
$info_svchost = (Get-Process -Name "svchost").Threads | ForEach-Object {
    "ID: $($_.Id) CPU TIME: $($_.TotalProcessorTime)"
}
$info_svchost
Write-Host""

Write-Host "========== conhost ==========="
$threads_conhost = (Get-Process -ProcessName "conhost").Threads.Count
Write-Host "Total threads: $threads_conhost"
Write-Host ""
$info_conhost = (Get-Process -Name "conhost").Threads | ForEach-Object {
    "ID: $($_.Id) CPU TIME: $($_.TotalProcessorTime)"
}
$info_conhost
Write-Host""

Write-Host "========== winlogon ==========="
$threads_winlogon = (Get-Process -ProcessName "winlogon").Threads.Count
Write-Host "Total threads: $threads_winlogon"
Write-Host ""
$info_winlogon = (Get-Process -Name "winlogon").Threads | ForEach-Object {
    "ID: $($_.Id) CPU TIME: $($_.TotalProcessorTime)"
}
$info_winlogon