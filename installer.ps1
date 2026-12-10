# Console de Mixage : installe (ou met a jour) la derniere version publiee sur GitHub (application + plugin VST3).
# Dans PowerShell :
#   irm https://raw.githubusercontent.com/BobFredGard/Console-de-Mixage-VST-Autonome/main/installer.ps1 | iex
# (c'est aussi ce que lance Installer-Console-de-Mixage.exe). Texte sans accents : lu tel quel par Windows PowerShell 5.
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$depot  = "BobFredGard/Console-de-Mixage-VST-Autonome"
$script = "https://raw.githubusercontent.com/$depot/main/installer.ps1"
$paquet = "https://github.com/$depot/releases/latest/download/Console-de-Mixage-Windows.zip"

$admin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin)
{
    # relance en administrateur (fenetre de confirmation Windows) et attend la fin
    Write-Host "Console de Mixage : demande des droits d'administrateur..."
    if ($PSCommandPath) { $arg = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" }
    else
    {
        $cmd = "[Net.ServicePointManager]::SecurityProtocol = 'Tls12'; irm '$script' | iex"
        $arg = "-NoProfile -ExecutionPolicy Bypass -EncodedCommand " + [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($cmd))
    }
    Start-Process powershell.exe -Verb RunAs -Wait -ArgumentList $arg
    return
}

$tmp = Join-Path $env:TEMP ("console-de-mixage-" + [guid]::NewGuid().ToString("N"))
try
{
    New-Item -ItemType Directory -Force -Path $tmp | Out-Null
    $version = ""
    try { $version = (Invoke-RestMethod "https://api.github.com/repos/$depot/releases/latest" -UseBasicParsing).tag_name } catch {}
    Write-Host "Telechargement de la Console de Mixage $version depuis GitHub..."
    $zip = Join-Path $tmp "cdm.zip"
    Invoke-WebRequest $paquet -OutFile $zip -UseBasicParsing
    Expand-Archive -LiteralPath $zip -DestinationPath "$tmp\x" -Force
    Get-ChildItem -LiteralPath "$tmp\x" -Recurse | Unblock-File
    $x = "$tmp\x"
    & "$x\installer-windows.ps1" -Application "$x\Console de Mixage.exe" -Plugin "$x\Console de Mixage.vst3\Contents\x86_64-win\Console de Mixage.vst3"
    Write-Host ""
    Write-Host "Installation terminee : icone Console de Mixage sur le Bureau et dans le Menu Demarrer," -ForegroundColor Green
    Write-Host "plugin VST3 dans C:\Program Files\Common Files\VST3. Desinstallation : Parametres > Applications." -ForegroundColor Green
}
catch { Write-Host ""; Write-Host ("Echec de l'installation : " + $_) -ForegroundColor Red }
finally { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
Read-Host "Appuyer sur Entree pour fermer"
