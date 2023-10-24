# Create a script that creates new accounts for a placebo system (placebo means here that the system not really exists). 
# The script takes one parameter filename. The parameter points to a csv file including user names. 
# Check first that the given file exist, then read all lines. 
# User's account is created by taking first four characters of lastname and two characters of firstname. 
# The account contains only lowercase letters. Give a message presented in the picture below. 
# If the given file does not exist, the script will show an error message. 

param (
    [string]$filename = "users.csv"
)

try {
    if (Test-Path $filename -PathType Leaf) {
        Write-Host "File '$filename' exists."
        
        $userAccounts = @()
        $csvData = Import-Csv -Path $filename

        if ($csvData) {
            foreach ($entry in $csvData) {
                $account = ($entry.LastName.Substring(0, 4) + $entry.FirstName.Substring(0, 2)).ToLower()
    
                $outputMessage = "Hello my colleague $($entry.FirstName) $($entry.LastName), this is your new account:`n$account"
                Write-Host $outputMessage
    
                $userAccounts += $account
            }
    
            Write-Host "$($userAccounts.Count) new accounts created successfully."
        } 
        else {
            Write-Host "No user names found in the CSV file."
        }
    }
    else {
        Write-Host "Error: File '$filename' does not exist."
    }
} 
catch {
    Write-Host "An error occurred: $($_.Exception.Message)"
}

    
