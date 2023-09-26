# Task 5 = PowerShell includes many kind of commands: alias, cmdlets, function and application. 
# Create a script that counts how many application PowerShell returns. 

$apps = Get-Command -CommandType Application
$anum = $apps.Count
Write-Host "You've got $anum applications in Powershell"