# Task 1 = Create a script that writes current logged username and current date to console. 

$u = $env:USERNAME
$d = Get-Date -Format d
Write-Host "Logged username is $u and today is $d."