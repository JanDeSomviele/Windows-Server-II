# RSAT tools installeren
Get-WindowsCapability -Name RSAT* -Online | Add-WindowsCapability -Online

$ssmsInstalUrl = "https://aka.ms/ssmsfullsetup"
$ssmspath = "C:\Installers\SSMS-Setup.exe"

if (!(Test-Path "C:\Installers")) {
    New-Item -ItemType Directory -Path "C:\Installers"
}

Invoke-Webrequest -Uri $ssmsInstalUrl -OutFile $ssmspath

# SSMS installeren (download .exe naar gedeelde map eerst!)
Start-Process -FilePath $ssmspath -ArgumentList "/install /quiet /norestart" -Wait
