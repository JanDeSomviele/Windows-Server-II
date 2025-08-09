# Netwerk instellen
New-NetIPAddress -InterfaceAlias "Ethernet 2" -IPAddress 192.168.24.11 -PrefixLength 24 -DefaultGateway 192.168.24.1
Set-DnsClientServerAddress -InterfaceAlias "Ethernet 2" -ServerAddresses 192.168.24.10

# # Naam en domeininstellingen
# Rename-Computer -NewName "server2" -Force -Restart

Start-Sleep -Seconds 10

# Rollen installeren
Install-WindowsFeature DNS -IncludeManagementTools
Add-DnsServerSecondaryZone -Name "ws2-2425-jan.hogent" -MasterServers 192.168.24.10 -ZoneFile "ws2-2425-jan.hogent.dns"
Add-DnsServerSecondaryZone -NetworkID "192.168.24.0" -ZoneFile "24.168.192.in-addr.arpa.dns" -MasterServers 192.168.24.10

# Create the secure credential
$Cred = New-Object -TypeName PSCredential -ArgumentList "jan", (ConvertTo-SecureString -String 'P@ssword123' -AsPlainText -Force)
# $Cred = New-Object -TypeName PSCredential -ArgumentList "vagrant", (ConvertTo-SecureString -String 'vagrant' -AsPlainText -Force)
# Join the computer to the domain
Add-Computer -DomainName "WS2-2425-jan.hogent" -Credential $Cred -Restart
