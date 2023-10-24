# Create a script that counts how many files are in user's home folder. 
# The script shows the home folder name and the number of the files. 


$fileList = Get-ChildItem $HOME

$fileCount = $fileList.Count

Write-Host "$fileCount files found in user's home folder: $HOME"
