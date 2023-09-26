# Task 5 = PowerShell includes many kind of commands: alias, cmdlets, function and application. 
# Create a script that counts how many application PowerShell returns. 

$commands = Get-Command | Measure-Object
$cnum = $commands.Count
Write-Host "You've got $cnum applications in Powershell"