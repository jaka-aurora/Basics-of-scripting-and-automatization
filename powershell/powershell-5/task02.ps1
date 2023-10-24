# Create a script that opens all the given urls to a browser. The script has one parameter filename. 
# The parameter points to a text file where urls are. 
# Check first that the given file exist, then read all lines and open the urls in a browser. 
# If the given file does not exist, the script will show a error message.

param (
    [string]$filename
)

# Check if the file exists
if (Test-Path $filename -PathType Leaf) {
    Write-Host "File '$filename' exists."

    # Read all lines from the text file
    $urls = Get-Content -Path $filename

    if ($urls) {
        foreach ($url in $urls) {
            try {
                # Open the URL in the default web browser
                Start-Process $url
                Write-Host "Opened URL: $url"
            } catch {
                Write-Host "Error opening URL: $url - $($_.Exception.Message)"
            }
        }
    } else {
        Write-Host "No URLs found in the text file."
    }
} else {
    Write-Host "Error: File '$filename' does not exist."
}
