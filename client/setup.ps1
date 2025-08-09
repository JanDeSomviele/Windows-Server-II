# IP automatisch via DHCP dus hier niets instellen voor IP

# # Naam instellen
# Rename-Computer -NewName "client" -Force -Restart

# Join domein
$Cred = New-Object pscredential -ArgumentList ([pscustomobject]@{
    UserName = "jan"
    Password = (ConvertTo-SecureString -String 'P@ssword123' -AsPlainText -Force)[0]
})
Add-Computer -DomainName "WS2-2425-jan.hogent" -Credential $Cred -Restart