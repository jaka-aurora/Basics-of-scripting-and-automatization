# Create a script that takes one parameter: foldername. 
# First check that the given folder exist, then write all names of files in the folder to a text file named files.txt. 
# Create the file to user's home folder. 
# If the folder does not exist, the script will show a message: "Sorry, {foldername} does not exist." 

param (
    [string]$foldername
)

if (Test-Path $foldername -PathType Container) {
        Write-Host "The folder '$foldername' exists."

        $files = Get-ChildItem -Path $foldername | Where-Object { -not $_.PSIsContainer }

        if ($files.Count -gt 0) {
            $filePath = Join-Path $foldername "files.txt"
    
            # Write the file names to the 'files.txt' file
            $fileNames = $files.Name
            $fileNames | Out-File -FilePath $filePath
    
            Write-Host "File names have been written to '$filePath'."
        } else {
            Write-Host "No files found in folder '$foldername'."
        }
    }
else {
    Write-Host "Sorry, folder '$foldername' does not exist."
}
