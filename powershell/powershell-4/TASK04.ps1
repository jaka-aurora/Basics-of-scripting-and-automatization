# Create a script that ask file names from an user. The names are asked until the user gives empty input. 
# After that, the script creates the files with given names to user's home folder. 
# The script writes the current date and time to the files in the following format 30.9.2021 12.30. 
# Finally show a message that how many files were created succesfully. 

$successCount = 0

while ($true) {
    $fileinput = Read-Host "Enter a file name (press Enter to finish)"
    
    if ([string]::IsNullOrEmpty($fileinput)) {
        break
    }

    $fileName = Join-Path $HOME $fileinput
    $fileContent = (Get-Date).ToString("dd.MM.yyyy HH.mm")

    try {
        Set-Content -Path $fileName -Value $fileContent -ErrorAction Stop
        $successCount++
    } catch {
        Write-Host "Failed to create file '$fileName': $($_.Exception.Message)"
    }
}

Write-Host "$successCount files were successfully created."
