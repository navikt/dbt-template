if ((Read-Host -Prompt "dbt development? (enter/n)") -eq "n") {
  exit
}


#Function to set up a virtual env for dbt
function Add-dbtenv {
  # Create environment (https://docs.python.org/3/library/venv.html)
  python -m venv .dbtenv
  # And activate
  ./.dbtenv/Scripts/activate.ps1
  # Install these packages to forsce python to use Windows Certificate Store.
  python -m pip install setuptools-scm pip-system-certs --trusted-host pypi.org --trusted-host  files.pythonhosted.org
  # Latest pip
  python -m pip install --upgrade pip
  # Install the latest dbt
  python -m pip install -r requirements.txt
}

#Verify correct directory
$CurrentDirectory = Get-Location
$leaf = Split-Path -Leaf $CurrentDirectory
if ($leaf -ne "dbt") {
  Try {
    cd dbt -ErrorAction Stop
  }
  Catch [System.Management.Automation.ItemNotFoundException]{
    Write-Host "Unable to locate dbt-dir! Exiting... "
    BREAK
  }
}

#Check if environment exists
$dbtEnv_exists = Test-Path -Path .dbtenv
if (-Not $dbtEnv_exists) {
  Add-dbtenv
}
Else{
  if ((Read-Host -Prompt "Update .dbtenv? (enter/y)") -eq "y") {
    Add-dbtenv
  }
}

./.dbtenv/Scripts/activate.ps1
dbt deps

$target = Read-Host -Prompt "Target db"
$target = $target.ToUpper()
$schema = "dvh_arb_person"
$creds = Get-Credential

$username = $creds.Username
if ($schema) {
  $username += "[$schema]"
  $env:DBT_DB_SCHEMA = $schema
} else {
  $env:DBT_DB_SCHEMA = $username
}
$env:DBT_ENV_SECRET_USER = $username
$env:DBT_ENV_SECRET_PASS = $creds.GetNetworkCredential().password
$env:DBT_DB_TARGET = $target

$env:DBT_PROFILES_DIR = Get-Location


# midlertidig fiks for thin client fra utviklerimage
Remove-Item -Path Env:https_proxy
$env:ORA_PYTHON_DRIVER_TYPE = "thin"
echo "ORA_PYTHON_DRIVER_TYPE: $env:ORA_PYTHON_DRIVER_TYPE"