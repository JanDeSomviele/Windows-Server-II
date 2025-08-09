Start-Service -Name vds

New-NetFirewallRule -DisplayName "SQL Server TCP Port 1433" -Direction Inbound -Protocol TCP -LocalPort 1433 -Action Allow
New-NetFirewallRule -DisplayName "SQL Server UDP Port 1434" -Direction Inbound -Protocol UDP -LocalPort 1434 -Action Allow

$driveLetter = (Get-Volume -FileSystemLabel "Sql*").DriveLetter
$setupPath = "$($driveLetter):\setup.exe"
Start-Process -FilePath $setupPath -ArgumentList "/ConfigurationFile=C:\vagrant\server2\configuration.ini" -Wait