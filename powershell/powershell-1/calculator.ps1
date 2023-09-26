# Task 3 = Ask two integers from a user, and return addition, subtraction, 
# multiplication and division of numbers. 

$a = Read-Host("Give me first integer")
$a = [int]$a
$b = Read-Host("Give me second integer")
$b = [int]$b
$sum = $a + $b
$minus = $a - $b
$multi = $a * $b
$divide = $a / $b
$divide = [single]$divide
Write-Host "Sum is $sum"
Write-Host "Subtraction is $minus"
Write-Host "Multiplication is $multi"
Write-Host "Division is $divide"