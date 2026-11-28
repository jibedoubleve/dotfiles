<#
    This file shoud be copied here: "$PROFILE"
#>

###############################################################################
## IMPORTS
###############################################################################
."$PSScriptRoot\helpers.ps1"
."$PSScriptRoot\aliases.ps1"

###############################################################################
## HEADER
###############################################################################
# If it is not an interactive prompt, useless to load the profile
if (!([Environment]::UserInteractive `
    -and -not $([Environment]::GetCommandLineArgs() | Where-Object { $_ -like '-NonI*' }))
) 
{ return }

###############################################################################
## FONCTIONS
###############################################################################
$prj = "D:\Projects"

#####
###############################################################################
## IMPORTS
###############################################################################
Measure-Execution  {
    Import-Module Terminal-Icons
} -Title "Configuring Terminal-Icons"

Measure-Execution {
    Set-PSReadLineOption -PredictionSource History
    Set-PSReadLineOption -PredictionViewStyle ListView
    Set-PSReadLineOption -EditMode Windows
} -Title "Configuring PSReadline"
###############################################################################
## MODULE CONFIGURATION
###############################################################################

Measure-Execution {
   Invoke-Expression (&starship init powershell)    
} -Title "Configuring Starship"


Measure-Execution {
    Invoke-Expression (& { (zoxide init powershell | Out-String) })
} -Title "Configuring Zoxide"

Measure-Execution {
    atuin init powershell | Out-String | Invoke-Expression
} -Title "Configuring Atuin"    

Write-Host "----------"