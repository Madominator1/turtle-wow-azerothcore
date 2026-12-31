# installer.ps1 - run by INSTALLER.bat, next to Wow.exe. Puts the right patch-z in Data, empties the Cache folder and makes WowTurtle.exe.
# Wow.exe is never changed. ASCII only: Windows PowerShell 5.1 reads this file as ANSI.
param([switch]$SansPause)
$ErrorActionPreference = 'Stop'
$ici = Split-Path -Parent $MyInvocation.MyCommand.Path
$jeu = Split-Path -Parent $ici
function Fin($fr, $en, $code) {
    $c = 'Green'; if ($code) { $c = 'Red' }
    Write-Host ''; Write-Host $fr -ForegroundColor $c; Write-Host $en -ForegroundColor $c; Write-Host ''
    if (-not $SansPause) { Read-Host 'Entree pour fermer / Enter to close' | Out-Null }
    exit $code
}
function Meme($a, $b) {
    if (-not (Test-Path -LiteralPath $b -PathType Leaf)) { return $false }
    if ((Get-Item -LiteralPath $a).Length -ne (Get-Item -LiteralPath $b).Length) { return $false }
    (Get-FileHash -LiteralPath $a).Hash -eq (Get-FileHash -LiteralPath $b).Hash
}
try {
    Write-Host '=== Turtle WoW 3.3.5a ==='
    if (-not (Test-Path -LiteralPath "$jeu\Wow.exe" -PathType Leaf)) { Fin 'ERREUR : Wow.exe n''est pas ici. Copie tout le contenu de PLAYER.zip dans le dossier de ton jeu.' 'ERROR: Wow.exe is not here. Copy everything of PLAYER.zip into your game folder.' 1 }
    foreach ($f in 'Data\patch-r.mpq', 'Data\patch-y.mpq', 'Turtle\patch-z-hd.turtle', 'Turtle\patch-z-normal.turtle', 'Turtle\TurtlePatcher.ps1') {
        if (-not (Test-Path -LiteralPath "$jeu\$f" -PathType Leaf)) { Fin "ERREUR : il manque $f. Copie tout le contenu de PLAYER.zip dans le dossier de ton jeu." "ERROR: $f is missing. Copy everything of PLAYER.zip into your game folder." 1 }
    }
    foreach ($p in Get-Process -ErrorAction SilentlyContinue) {
        if ($p.Name -like 'wow*' -and $p.Path -and (Split-Path -Parent $p.Path) -eq $jeu) { Fin 'ERREUR : le jeu est ouvert. Ferme-le, puis recommence.' 'ERROR: the game is open. Close it, then try again.' 1 }
    }

    # 1) patch-z : the HD client has its own patch-x.mpq
    $sorte = 'normal'; if (Test-Path -LiteralPath "$jeu\Data\patch-x.mpq" -PathType Leaf) { $sorte = 'hd' }
    Write-Host "1/3  Client $sorte"
    $src = "$ici\patch-z-$sorte.turtle"; $dst = "$jeu\Data\patch-z.mpq"
    if (-not (Meme $src $dst)) {
        Copy-Item -LiteralPath $src -Destination "$dst.tmp" -Force
        if (Test-Path -LiteralPath $dst) { Move-Item -LiteralPath $dst -Destination "$ici\patch-z-avant.bak" -Force }
        Move-Item -LiteralPath "$dst.tmp" -Destination $dst
    }
    # 2) Cache : the game makes it again by itself
    Write-Host '2/3  Cache'
    if (Test-Path -LiteralPath "$jeu\Cache" -PathType Container) { Remove-Item -LiteralPath "$jeu\Cache" -Recurse -Force }
    # 3) WowTurtle.exe
    Write-Host '3/3  WowTurtle.exe'
    & powershell -NoProfile -ExecutionPolicy Bypass -File "$ici\TurtlePatcher.ps1" -Jeu $jeu -SansPause
    if ($LASTEXITCODE) { Fin 'ERREUR : WowTurtle.exe n''a pas ete fait. Lis le message en rouge plus haut.' 'ERROR: WowTurtle.exe was not made. Read the red message above.' 1 }
    Fin "C'EST FINI ! Joue avec WowTurtle.exe" 'DONE! Play with WowTurtle.exe' 0
} catch {
    Fin "ERREUR : $($_.Exception.Message)" 'Close the game, or move it out of Program Files, then try again.' 1
}
