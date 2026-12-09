<#
.SYNOPSIS
    Standardized Active Directory New-Hire Account Provisioning Script
.DESCRIPTION
    Creates a new AD user account in the designated department OU, sets initial credentials,
    and assigns role-based security groups. (Sanitized lab template using corp.local)
#>

Import-Module ActiveDirectory

# --- Sanitized Sample Input Variables ---
$FirstName   = "John"
$LastName    = "Doe"
$SamAccount  = "jdoe"
$Domain      = "corp.local"
$UPN         = "$SamAccount@$Domain"
$DisplayName = "$FirstName $LastName"
$Department  = "Operations"
$JobTitle    = "Systems Coordinator"
$TargetOU    = "OU=Users,OU=$Department,DC=corp,DC=local"

# Generate secure temporary password (force change at next logon)
$TempPassword = ConvertTo-SecureString "TempPass2026!#" -AsPlainText -Force

# --- Create AD User ---
try {
    New-ADUser `
        -Name $DisplayName `
        -GivenName $FirstName `
        -Surname $LastName `
        -SamAccountName $SamAccount `
        -UserPrincipalName $UPN `
        -DisplayName $DisplayName `
        -Department $Department `
        -Title $JobTitle `
        -Path $TargetOU `
        -AccountPassword $TempPassword `
        -ChangePasswordAtLogon $true `
        -Enabled $true `
        -ErrorAction Stop

    Write-Host "[SUCCESS] AD Account created for $DisplayName ($UPN)" -ForegroundColor Green

    # --- Assign Standard Role-Based Security Groups ---
    $DefaultGroups = @(
        "SG-All-Staff",
        "SG-VPN-Users",
        "SG-$Department-Team"
    )

    foreach ($Group in $DefaultGroups) {
        Add-ADGroupMember -Identity $Group -Members $SamAccount -ErrorAction Stop
        Write-Host " -> Added to group: $Group" -ForegroundColor Cyan
    }
}
catch {
    Write-Host "[ERROR] Provisioning failed: $($_.Exception.Message)" -ForegroundColor Red
}
