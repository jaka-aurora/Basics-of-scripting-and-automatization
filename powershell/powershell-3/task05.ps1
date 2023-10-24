# Create a script that takes two parameters: foldername and newname. Check first if the given folder, exists. 
# If not, show a proper message and quit the script. 
# If the folder exist, count files in the folder, and ask from a user: "All {number} files will be renamed with name {newname}. Yes/No". 
# If the user returns "Yes", rename all files in the folder.

param (
    [string]$foldername,
    [string]$newname
)

if (Test-Path $foldername -PathType Container) {
    Write-Host "'$foldername' exists."

    $allFiles = Get-ChildItem -Path $foldername
    $c = $allFiles.Count
    $number = [int]$c
    Write-Host "$c files in folder '$foldername'"

    $response = Read-Host "All $number files will be renamed with name '$newname'. Yes/No"

    if ($response -eq "Yes") {
        $newNames = @()
        # Generate the new names and add them to the list
        foreach ($file in $allFiles) {
            $extension = $file.Extension
            $newNames += "$newname$extension"
        }

        # Rename the files using the new names from the list
        for ($i = 1; $i -le $c; $i++) {
            Rename-Item -Path $allFiles[$i].FullName -NewName $newNames[$i]
        }

        Write-Host "All files have been renamed as '$newname'."
    } 
    else {
        Write-Host "Renaming operation canceled."
    }
}
else {
    Write-Host "Sorry, folder '$foldername' does not exist."
}
