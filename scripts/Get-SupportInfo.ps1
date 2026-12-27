<#
.SYNOPSIS
    Saves basic computer details to a text file for a support technician.
.DESCRIPTION
    Read-only: it changes no settings and sends nothing over the internet.
    The report includes the computer name and local IP addresses.
.EXAMPLE
    .\Get-SupportInfo.ps1
#>
param(
    [string]$OutputPath = "support-info.txt"
)

$ErrorActionPreference = "Stop"

# Read the computer, Windows, and drive details. DriveType 3 = internal drives.
$computer = Get-CimInstance -ClassName Win32_ComputerSystem
$windows  = Get-CimInstance -ClassName Win32_OperatingSystem
$drives   = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3"
$networks = Get-CimInstance -ClassName Win32_NetworkAdapterConfiguration -Filter "IPEnabled=True"

$uptime = (Get-Date) - $windows.LastBootUpTime

$report = @(
    "SUPPORT INFORMATION"
    "Created: $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
    ""
    "COMPUTER"
    "Name:    $($computer.Name)"
    "Model:   $($computer.Manufacturer) $($computer.Model)"
    "Memory:  $([math]::Round($computer.TotalPhysicalMemory / 1GB, 1)) GB"
    ""
    "WINDOWS"
    "Version: $($windows.Caption) (build $($windows.BuildNumber))"
    "Uptime:  $($uptime.Days) days, $($uptime.Hours) hours"
    ""
    "DRIVES"
)

foreach ($drive in $drives) {
    # Skip drives that report no size, such as locked ones.
    if (-not $drive.Size) { continue }

    $freeGB      = [math]::Round($drive.FreeSpace / 1GB, 1)
    $totalGB     = [math]::Round($drive.Size / 1GB, 1)
    $freePercent = [math]::Round(($drive.FreeSpace / $drive.Size) * 100)
    $line        = "$($drive.DeviceID) $freeGB GB free of $totalGB GB ($freePercent%)"

    if ($freePercent -lt 10) { $line += "  <-- LOW SPACE" }
    $report += $line
}

$report += ""
$report += "NETWORK"

if (-not $networks) {
    $report += "No active network connection found."
}

foreach ($network in $networks) {
    $report += "$($network.Description): $($network.IPAddress -join ', ')"
}

$report | Set-Content -Path $OutputPath -Encoding UTF8
Write-Host "Report saved to $OutputPath"
