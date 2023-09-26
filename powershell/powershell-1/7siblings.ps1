# Task 4 = Create an array named $names, that includes seven (7) names. 
# Create a script that show how many items is in the array, show the items 
# and also the first and last name of the array. 

$names = @("Mikko", "Pilvi", "Ville", "Sanna", "Eeva", "Marit", "Joni")
$num = $names.Count
Write-Host "There are $num siblings: $names"
$first = $names[0]
$last = $names[6]
Write-Host "The oldest is $first and the youngest is $last"