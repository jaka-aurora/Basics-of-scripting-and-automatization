# Create a script that counts how many files and folders are in given folder. 
# The script shows the name of the folder and the number of the files. 
$folderName = Read-Host("Please, give the folder path")

$fileList = Get-ChildItem $folderName

$fileCount = $fileList.Count

Write-Host "$fileCount files found in user's home folder: $folderName"