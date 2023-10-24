# Create a script that takes one parameter: foldername. Check if the given folder exist. 
# If the folder exist: show how many files are in the folder and then list the files of the folder. 
# If the folder does not exist, the script will show a message: "Sorry, {foldername} does not exist.".

param (
    [string]$foldername
)

if (Test-Path $foldername -PathType Container) {
    $fileCount = (Get-ChildItem $foldername -File).Count

    $fileList = Get-ChildItem $foldername -File | Select-Object Name

    Write-Host "$fileCount files in folder $foldername"
    $fileList
} else {
    Write-Host "Sorry, '$foldername' does not exist."
}