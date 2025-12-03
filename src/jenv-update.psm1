function Invoke-Update {
    param (
        [Parameter(Mandatory = $true)][object]$config,
        [Parameter(Mandatory = $true)][boolean]$help,
        [Parameter(Mandatory = $true)][string]$name,
        [Parameter(Mandatory = $true)][string]$path
    )

    if ($help) {
        Write-Host '"jenv update" <name> <path>'
        Write-Host "With this command you can update an existing JEnv java version to a new installed java version"
        Write-Host '<name> is an alias that already exists and you have to have given before to the java version for easier referencing.'
        Write-Host '<path> is the updated path to the parent of your bin folder. For example: "C:\Program Files\Java\jdk-17"'
        Write-Host 'You have to register your JEnvs first before you can use "jenv change", "jenv use" or "jenv local"'
        Write-Host 'List all registered java versions with "jenv list"'
        Write-Host 'This command is not used to specify local JEnvs. Use "jenv local" for this approach'
        return
    }

    # Name cannot be remove due to the local remove
    if ($name -eq "remove") {
        Write-Output 'Your JEnv name cannot be "remove". Checkout "jenv remove"'
        return
    }

    # Check if the path is a valid java home
    if (!(Test-Path -Path $path/bin/java.exe -PathType Leaf)) {
        Write-Output ($path + "/bin/java.exe not found. Your Path is not a valid JAVA_HOME")
        return
    }

    # Find and update existing JEnv
    $found = $false
    foreach ($jenv in $config.jenvs) {
        if ($jenv.name -eq $name) {
            $jenv.path = $path
            $found = $true
            Write-Output ("Successfully updated the JEnv $name with new path: $path")
            break
        }
    }

    if (!$found) {
        Write-Output "No JEnv found with the name $name. Consider using ""jenv list"" or ""jenv add"""
        return
    }
}