$OU = "Distinguished Name"

Get-ADUser -Filter * -SearchBase $OU -Properties Manager |
    Select-Object Name, SamAccountName, UserPrincipalName, @{n='Manager';e={$_.Manager -replace '^CN=(.+?),(OU|CN)=.*','$1'}} |
    Export-Csv C:\Temp\ManagersList.csv -NoTypeInformation