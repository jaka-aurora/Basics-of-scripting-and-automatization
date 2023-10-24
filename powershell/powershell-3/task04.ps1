# Create a script that takes three parameters: foldername, filename and number. 
# Check first if the given folder, exists. If not, create the folder. 
# After that create as many new files as the number argument says to the folder. 
# Finally return a report how many files has been created, and list the names of the files.

param (
    [string]$foldername,
    [string]$filename,
    [int]$number
)

if (Test-Path $foldername -PathType Container) {
        Write-Host "'$foldername' exists."
        for ($i=1; $i -le $number; $i++) {
            $baseFileName = [System.IO.Path]::GetFileNameWithoutExtension($filename)
            $fileExtension = [System.IO.Path]::GetExtension($filename)

            $newFileName = "$baseFileName$i$fileExtension"
            $fullPath = Join-Path $foldername $newFileName

            New-Item -Path $fullPath -ItemType File
        }
        
        $allFiles = $foldername | Get-ChildItem
        $c = $allFiles.Count
        Write-Host "$c files created in folder '$foldername'"
        Write-Host "List of files: $allFiles"
    }
else {
    Write-Host "Sorry, folder '$foldername' does not exist."
    $newfile = Read-Host "Create the folder '$foldername'? Yes/No"
    if ($newfile -eq "Yes") {
        New-Item -Path $foldername -ItemType Directory
        for ($i=1; $i -le $number; $i++) {
            $baseFileName = [System.IO.Path]::GetFileNameWithoutExtension($filename)
            $fileExtension = [System.IO.Path]::GetExtension($filename)

            $newFileName = "$baseFileName$i$fileExtension"
            $fullPath = Join-Path $foldername $newFileName

            New-Item -Path $fullPath -ItemType File
        }
        
        $allFiles = $foldername | Get-ChildItem
        $c = $allFiles.Count
        Write-Host "$c files created in folder '$foldername'"
        Write-Host "List of files: $allFiles"
    }
    else {
        Write-Host "Aborted."
    }
}

