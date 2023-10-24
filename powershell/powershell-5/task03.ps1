# Create a script that creates new localusers by a given csv-file. The script has one parameter filename. 
# Check first that the given file exist, then read all lines and create a new local user account for every user in file. 
# The account name is created same way as in the task 01. You can use in this script the parameter NoPassword Please remember: you have to run this script with Administrator privileges that you can use the New-LocalUser cmdlet. 
# If the given file does not exist, the script gives a proper error message.
# Please note: and you can delete creted local users after you have tested that your script is working. 
# Please remember take a screenshot from your test run. 

param (
    [string]$filename = "users.csv"
)

# Check if the file exists
if (Test-Path $filename -PathType Leaf) {
    
    $csvData = Import-Csv -Path $filename

    if ($csvData) {
        $errorCount = 0

        foreach ($entry in $csvData) {
            $firstName = $entry.FirstName
            $lastName = $entry.LastName
            $username = ($lastName.Substring(0, 4) + $firstName.Substring(0, 2)).ToLower()

            $confirmation = Read-Host "A new local account will be created for $firstName $lastName. [Yes]/No"
            
            if ($confirmation -eq "Yes") {
                try {
                    New-LocalUser -Name $username -NoPassword
                } catch {
                    Write-Host "Error creating local user account: $username - $($_.Exception.Message)"
                    $errorCount++
                }
            } 
            else {
                Write-Host "Account creation for $firstName $lastName was skipped."
            }
        } 

        Write-Host "$($csvData.Count - $errorCount) new local user accounts created successfully."
        
        if ($errorCount -gt 0) {
            Write-Host "$errorCount errors occurred during account creation."
        }

    } 
    else {
        Write-Host "No user names found in the CSV file."
    }

} 
else {
    Write-Host "Error: File '$filename' does not exist."
}
