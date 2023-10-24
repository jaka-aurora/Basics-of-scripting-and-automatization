# Create a script that writes information of all the local users in a computer to a CSV-file. 
# The script has one parameter filename. 
# The information includes local users's 1) name 2) full name 3) SID and 4) lastlogon. 

param (
    [string]$filename
)

# Get information about local users
$localUsers = Get-LocalUser

if ($localUsers) {
    $userList = @()

    foreach ($user in $localUsers) {
        $userProperties = [ordered]@{
            "Name"      = $user.Name
            "FullName"  = $user.FullName
            "SID"       = $user.SID
            "LastLogon" = $null
        }
        
        if ($null -ne $user.LastLogon) {
            $userProperties["LastLogon"] = (Get-Date -Date $user.LastLogon).ToString("yyyy-MM-dd HH:mm:ss")
        }

        $userList += New-Object PSObject -Property $userProperties
    }

    # Export the user information to a CSV file
    $userList | Export-Csv -Path $filename -NoTypeInformation

    Write-Host "User information has been written to '$filename'."
} 
else {
    Write-Host "No local users found on this computer."
}