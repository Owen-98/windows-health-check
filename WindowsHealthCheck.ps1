write-host "Windows System Health Check"
write-host ""

write-host "----Basic System Information----"

$os = Get-CimInstance Win32_OperatingSystem

write-host "Computer Name: $env:COMPUTERNAME"
write-host "Operating System: $($os.Caption)"
write-host "OS Version: $($os.Version)"
write-host "Architecture: $($os.OSArchitecture)"
write-host ""