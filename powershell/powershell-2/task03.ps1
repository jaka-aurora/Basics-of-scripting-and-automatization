# Create a script that takes three parameters, the type of the parameters is string. 
# The script order the given strings by string length. 
# Test your script at least with four different test runs, like in the picture. 

param (
    [string]$p1 = "",
    [string]$p2 = "",
    [string]$p3 = ""
)

$pList = @($p1, $p2, $p3)

$pSort = $pList | Sort-Object {$_.Length}
Write-Host "Parameters are $pList"
Write-Host "Your ordered words are: $pSort."