write-host "Windows System Health Check"
write-host ""

write-host "----Basic System Information----"
$os = Get-CimInstance Win32_OperatingSystem
write-host "Computer Name: $env:COMPUTERNAME"
write-host "Operating System: $($os.Caption)"
write-host "OS Version: $($os.Version)"
write-host "Architecture: $($os.OSArchitecture)"
write-host ""

Write-host "----CPU & RAM Usage----"
write-host "-CPU-"
$cpu = Get-CimInstance Win32_Processor
$cpuUsage = $cpu.LoadPercentage
Write-Host "CPU Usage: $cpuUsage%"
Write-host ""
 
Write-host "-RAM-"
$totalRAM = $os.TotalVisibleMemorySize
$freeRAM = $os.FreePhysicalMemory
$ramusage = [math]::Round((1 - $freeRAM / $totalRAM) * 100)
write-host "RAM Usage: $ramUsage%"
write-host ""

Write-Host "----Disk Space----"
$disk = Get-PSDrive C
$totalSpace = [math]::Round(($disk.Used + $disk.Free) / 1GB, 2)
$usedSpace = [math]::Round($disk.Used / 1GB, 2)
$freeSpace = [math]::Round($disk.Free / 1GB, 2)
Write-Host "Total Space: $totalSpace GB"
write-host "Used Space: $usedSpace GB"
write-host "Free Space: $freeSpace GB"
