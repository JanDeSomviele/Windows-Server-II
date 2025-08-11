# Install DNS, DHCP, ADCS roles 
Install-WindowsFeature DNS -IncludeManagementTools
Install-WindowsFeature ADCS-Cert-Authority, ADCS-Web-Enrollment -IncludeManagementTools

# Configure DNS forward zone
Add-DnsServerPrimaryZone -Name "WS2-2425-jan.hogent" -ReplicationScope "Forest" -ZoneFile "WS2-2425-jan.hogent.dns"

# Configure reverse lookup zone
Add-DnsServerPrimaryZone -NetworkID "192.168.24.0/24"  -ReplicationScope "Forest"

# Voeg A- en PTR-records toe
Add-DnsServerResourceRecordA -Name "server1" -ZoneName "WS2-2425-jan.hogent" -IPv4Address 192.168.24.10
Add-DnsServerResourceRecordPtr -Name "10" -ZoneName "24.168.192.in-addr.arpa" -PtrDomainName "server1.WS2-2425-jan.hogent"

Add-DnsServerResourceRecordA -Name "server2" -ZoneName "WS2-2425-jan.hogent" -IPv4Address 192.168.24.11
Add-DnsServerResourceRecordPtr -Name "11" -ZoneName "24.168.192.in-addr.arpa" -PtrDomainName "server2.WS2-2425-jan.hogent"

Add-DnsServerResourceRecordA -Name "intranet" -ZoneName "WS2-2425-jan.hogent" -IPv4Address 192.168.24.12
Add-DnsServerResourceRecordPtr -Name "12" -ZoneName "24.168.192.in-addr.arpa" -PtrDomainName "intranet.WS2-2425-jan.hogent"

# Enable zone transfers
Set-DnsServerPrimaryZone -Name "WS2-2425-jan.hogent" -Notify Notify -SecondaryServers 192.168.24.11 -SecureSecondaries TransferToSecureServers
Set-DnsServerPrimaryZone -Name "24.168.192.in-addr.arpa" -Notify Notify -SecondaryServers 192.168.24.11 -SecureSecondaries TransferToSecureServers

# Configure DHCP scope 
Add-DhcpServerv4Scope -Name "ClientScope" -StartRange "192.168.24.101" -EndRange "192.168.24.200" -SubnetMask "255.255.255.0"
Set-DhcpServerv4OptionValue -ScopeId "192.168.24.0" -DnsServer "192.168.24.10" -Router "192.168.24.1" -DnsDomain "WS2-2425-jan.hogent" -PassThru
Add-Dhcpserverv4ExclusionRange -ScopeId "192.168.24.0" -StartRange "192.168.24.151" -EndRange "192.168.24.200"

# DHCP authorize
Add-DhcpServerInDC -DnsName "server1.WS2-2425-jan.hogent" -IPAddress "192.168.24.10"

# Install and configure AD Certificate Services
Install-AdcsCertificationAuthority -CAType "EnterpriseRootCA" -CACommonName "CAWS2" -KeyLength 2048 -HashAlgorithm SHA256 -CryptoProviderName "RSA#Microsoft Software Key Storage Provider" -ValidityPeriod Years -ValidityPeriodUnits 5 -Force

# Install web enrollment
Import-Module ServerManager
Install-AdcsWebEnrollment -Force
Install-AdcsEnrollmentWebService -CAConfig "server1.WS2-2425-jan.hogent\CAWS2" -Force

# Install web enrollment
Add-WindowsFeature Adcs-Enroll-Web-Svc
# GPO naam
$gpoName = "Distribute-Root-CA-Certificate"

# Pad naar het certificaat van de root CA
$certPath = "C:\Windows\System32\certsrv\CertEnroll\$(hostname).*_CA.cer"

# GPO aanmaken
New-GPO -Name $gpoName -Comment "Trust internal CA on all domain clients and servers"

# GPO linken aan het domein
New-GPLink -Name $gpoName -Target "dc=WS2-2425-jan,dc=hogent"

# Import Group Policy module
Import-Module GroupPolicy

# Restart services
Restart-Service DNS
Restart-Service DHCPServer

Write-Output "Server1 DNS, DHCP, CA configuration done."