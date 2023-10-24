# Create a script that takes two parameters: foldername and filename. 
# Check first if the given file is in the given folder. If the file exists, show a proper message. 
# If it does not exist, ask from a user "Create the file {filename}? Yes/No". 
# If the user returns "Yes", create the file to the folder. 

param (
    [string]$foldername,
    [string]$filename
)

$fullFilePath = Join-Path $foldername $filename

if (Test-Path $fullFilePath -PathType Leaf) {
    Write-Host "The file '$filename' in folder '$foldername' exists."
}
else {
    Write-Host "Sorry, file '$filename' in folder '$foldername' does not exist."
    $newfile = Read-Host "Create the file '$filename'? Yes/No"
    if ($newfile -eq "Yes") {
        New-Item -Path $fullFilePath -ItemType File
    }
}