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


