New-NetFirewallRule -DisplayName "Allow ICMPv4-In" -Protocol ICMPv4

Import-Module ActiveDirectory
Add-ADGroupMember -Identity "Domain Admins" -Members "vagrant"
New-ADUser -Name "jan" -GivenName "jan" -Surname "jan" -SamAccountName "jan" -UserPrincipalName "jan@WS2-2425-jan.hogent" -Path "OU=Domain Controllers,DC=WS2-2425-jan,DC=hogent" -AccountPassword (ConvertTo-SecureString "P@ssword123" -AsPlainText -Force) -Enabled $true -PassThru
New-ADUser -Name "jan2" -GivenName "jan2" -Surname "jan2" -SamAccountName "jan2" -UserPrincipalName "jan2@WS2-2425-jan.hogent" -Path "OU=Domain Controllers,DC=WS2-2425-jan,DC=hogent" -AccountPassword (ConvertTo-SecureString "P@ssword123" -AsPlainText -Force) -Enabled $true -PassThru


Add-ADGroupMember -Identity "Domain Admins" -Members "jan"
Add-ADGroupMember -Identity "Domain Admins" -Members "jan2"
Unlock-ADAccount -Identity "vagrant"
Unlock-ADAccount -Identity "jan"
Unlock-ADAccount -Identity "jan2"
