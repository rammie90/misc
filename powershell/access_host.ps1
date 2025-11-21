<#
If you can't execute .ps1 script, please check execution policy:

    PS> Get-ExecutionPolicy -list

Policy for LocalMachine should not be "Restricted".
To change the policy, run command below with admin authority:

    PS-admin> Set-ExecutionPolicy RemoteSigned
#>

param(
    [Parameter(Position=0)]$hostname,
    [Parameter(Position=1)]$user,
    [string]$p=22
)

if(-not $hostname -or -not $user) {
    Write-Host "[ERROR] <hostname> and <username> is mandatory."
    Write-Host "[INFO]  Usage: .\access_host.ps1 <hostname> <username> [-p <port#>]"
    exit
}

$hostip=""

switch ($hostname) {
    "localhost" { $hostip="127.0.0.1" }

    default {
        Write-Host "[ERROR] <$($hostname)> is not registered."
        exit
    }
}

$command="ssh -Y ${user}@${hostip} -p $p"

Write-Host "[INFO] acess <$($hostip)> as <$($user)>"
Write-Host $command
Invoke-Expression $command
