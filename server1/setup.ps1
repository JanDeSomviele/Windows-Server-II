# Netwerk instellen
New-NetIPAddress -InterfaceAlias "Ethernet 2" -IPAddress 192.168.24.10 -PrefixLength 24 -DefaultGateway 192.168.24.1
Set-DnsClientServerAddress -InterfaceAlias "Ethernet 2" -ServerAddresses 127.0.0.1

New-NetFirewallRule -DisplayName "Allow ICMPv4-In" -Protocol ICMPv4
# # Naam en domeininstellingen
# Rename-Computer -NewName "server1" -Force -Restart

Start-Sleep -Seconds 10

# Rollen installeren
Install-WindowsFeature AD-Domain-Services, DNS, DHCP, RSAT-DHCP -IncludeManagementTools

# Domein opzetten
Import-Module ADDSDeployment
Install-ADDSForest `
  -DomainName "WS2-2425-jan.hogent" `
  -InstallDNS `
  -ForestMode "WinThreshold" `
  -DomainMode "WinThreshold" `
  -SafeModeAdministratorPassword (ConvertTo-SecureString "P@ssword123" -AsPlainText -Force) `
  -Force

# Script stopt hier vanwege reboot door domain setup
