# Create a function named Get-FiluInfo that shows Name and Length properties of all files in user's home folder. 
# Run the function to prove that it works. 

function GetFiluInfo {
    Get-ChildItem $HOME | Where-Object {$_.PsIsContainer -ne $True} | Format-Table Name, Length
}