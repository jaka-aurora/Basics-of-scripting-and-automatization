# Create a function named Get-FiluInfo2 that shows Name, Length, LastWriteTime properties of files with given extension in user's home folder. 
# The extension is like .txt or .csv, and it has been given as a parameter. 
# Run the function to prove that it works. 

function GetFiluInfo2 {
    Param([string]$ext)

    $filter = "*$ext"
    $files = Get-ChildItem -Path $HOME -Filter $filter

    if ($files.Count -gt 0) {
        $fileInfo = $files | Select-Object Name, Length, LastWriteTime
        $fileInfo
    } else {
        Write-Host "No files with the '$extension' extension found in the user's home folder."
    }

}
