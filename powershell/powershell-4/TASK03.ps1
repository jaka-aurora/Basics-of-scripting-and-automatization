# Create a script that ask workstation names from an user. The names are asked until the user gives empty input. 
# After that, the script writes all names to a file in user's home folder. 
# The file name is given with the parameter: filename. 
# Finally show a proper message that the file was created succesfully. Please, read about manipulating arrays

param (
    [string]$filename
)

$workstationNames = @()

while ($true) {
    $nameinput = Read-Host "Enter a workstation name (press Enter to finish)"
    
    if ([string]::IsNullOrEmpty($nameinput)) {
        break
    }
    
    $workstationNames += $nameinput
}

if ($workstationNames.Count -gt 0) {
    $filePath = Join-Path $HOME $filename
    $workstationNames | Out-File -FilePath $filePath

    Write-Host "Workstation names have been successfully saved to '$filePath'."
} else {
    Write-Host "No workstation names were provided, and the file was not created."
}
