# In this task you have to create a new function called Add-MyEvent. 
# The function takes two parameter: Type and Message. The type can be: Error, Warning, or Information. 
# Message is a clear message. Add the following functionality to the task 04 using your new function.
# - if the script can create a new CSV-file succesfully, then it will add a Information message to the eventlog. 
# - if the script cannot create a file succesfully, then it adds a Error message to the eventlog.
# Before using your new function create a new source named "MyPowerShell" to the Evenlog for writing your events. 

function Add-MyEvent {
    param (
        [string]$Type,
        [string]$Message
    )

    Write-EventLog -LogName "Application" -Source "MyPowerShell" -EntryType $Type -EventID 1 -Message $Message
}

$localUsers = Get-LocalUser

if ($localUsers) {
    $userList = @()

    foreach ($user in $localUsers) {
        $userProperties = [ordered]@{
            "Name"     = $user.Name
            "FullName" = $user.FullName
            "SID"      = $user.SID
            "LastLogon" = $null 
        }

        if ($null -ne $user.LastLogon) {
            $userProperties["LastLogon"] = (Get-Date -Date $user.LastLogon).ToString("yyyy-MM-dd HH:mm:ss")
        }

        $userList += New-Object PSObject -Property $userProperties
    }

    $filename = "user_info.csv"

    try {
        $userList | Export-Csv -Path $filename -NoTypeInformation
        Add-MyEvent -Type "Information" -Message "User information has been written to '$filename'."
        Write-Host "User information has been written to '$filename'."
    } catch {
        Add-MyEvent -Type "Error" -Message "Error writing user information to '$filename': $($_.Exception.Message)"
        Write-Host "Error writing user information to '$filename': $($_.Exception.Message)"
    }
} else {
    Add-MyEvent -Type "Error" -Message "No local users found on this computer."
    Write-Host "No local users found on this computer."
}
