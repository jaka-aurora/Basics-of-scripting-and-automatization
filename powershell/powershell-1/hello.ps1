# Task 2 = Ask from a user his/her firstname, lastname and groupcode. 
# Save them to variables. After that show the following info in console. 

$fname = Read-Host("Please, give me your first name")
$lname = Read-Host("Please, give me your last name")
$gcode = Read-Host("Please, give me your group code")
Write-Host "Welcome to the course: $lname $fname $gcode"