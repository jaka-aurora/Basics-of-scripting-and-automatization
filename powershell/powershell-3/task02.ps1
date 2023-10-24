# Create a script that takes two parameters: foldername and filename. Check first if the given folder exist. 
# If the folder exists, check if the file exists in the folder. If true, show a proper message. 
# If it does not exist, show a message: "Sorry, {filename} in the {foldername} does not exist.". 

param (
    [string]$foldername,
    [string]$filename
)

if (Test-Path $foldername -PathType Container) {
    $fullFilePath = Join-Path $foldername $filename
    if (Test-Path $fullFilePath -PathType Leaf) {
        Write-Host "The file '$filename' in folder '$foldername' exists."
    }
    else {
        Write-Host "Sorry, file '$filename' in folder '$foldername' does not exist."
    }
} 
else {
    Write-Host "Sorry, folder '$foldername' does not exist."
}
