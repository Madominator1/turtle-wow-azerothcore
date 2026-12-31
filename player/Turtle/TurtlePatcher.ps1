# TurtlePatcher.ps1 - creates WowTurtle.exe from Wow.exe (WoW 3.3.5a build 12340).
# Wow.exe is NEVER modified. The player chooses which exe to start.
# Fix: the character-create screen of 12340 has a fixed table for races 0..21;
# the High Elf (race 22) crashed the client. The table is moved into a new
# section (.ghrace) and enlarged to races 0..63.
# Fix 2: an ordinary Wow.exe checks the signature of the login and character
# screen files, which patch-r.mpq replaces ("Your login interface files are
# corrupt"). The copy accepts them, like the Wow.exe of the ChromieCraft HD
# client. If Wow.exe already accepts them, these bytes stay as they are.

param([string]$Jeu, [switch]$SansPause)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
if ($Jeu) { $here = $Jeu }
$src  = Join-Path $here 'Wow.exe'
$dst  = Join-Path $here 'WowTurtle.exe'

function Fail($msg) {
    Write-Host ''
    Write-Host "ERREUR / ERROR : $msg" -ForegroundColor Red
    Write-Host 'Rien n''a ete modifie. / Nothing was changed.'
    if (-not $SansPause) { Read-Host 'Entree pour fermer / Enter to close' | Out-Null }
    exit 1
}
trap { Fail $_.Exception.Message }

Write-Host '=== Turtle content - patcher WowTurtle.exe ==='
if (-not (Test-Path -LiteralPath $src)) { Fail "Wow.exe introuvable dans $here (mettez ce patcher dans le dossier du jeu / put this patcher in the game folder)" }

$d = [System.IO.File]::ReadAllBytes($src)
function U16($o) { [BitConverter]::ToUInt16($d, $o) }
function U32($o) { [BitConverter]::ToUInt32($d, $o) }
function W32($o, [uint32]$v) { [BitConverter]::GetBytes($v).CopyTo($d, $o) }

if ($d.Length -lt 0x400 -or $d[0] -ne 0x4D -or $d[1] -ne 0x5A) { Fail 'Wow.exe n''est pas un programme valide / Wow.exe is not a valid program' }
$pe    = U32 0x3C
if ($pe -gt ($d.Length - 0x200) -or (U32 $pe) -ne 0x00004550) { Fail 'Wow.exe est abime (en-tete invalide) / Wow.exe is damaged (bad header)' }
if ((U16 ($pe + 4)) -ne 0x14C) { Fail 'Wow.exe est en 64 bits : il faut le Wow.exe 32 bits de 3.3.5a (12340) / this Wow.exe is 64-bit: the 32-bit 3.3.5a (12340) one is needed' }
$nsec  = U16 ($pe + 6)
$optsz = U16 ($pe + 20)
$opt   = $pe + 24
$sh    = $opt + $optsz
$base  = U32 ($opt + 28)
if ($base -ne 0x400000) { Fail 'ce n''est pas un Wow.exe 3.3.5a (12340) 32 bits / not a 32-bit 3.3.5a (12340) Wow.exe' }

# already patched?
for ($i = 0; $i -lt $nsec; $i++) {
    $name = [System.Text.Encoding]::ASCII.GetString($d, $sh + 40 * $i, 8).TrimEnd([char]0)
    if ($name -eq '.ghrace') { Fail 'ce Wow.exe est deja patche : remets le Wow.exe d''origine a cote du patcher / this Wow.exe is already patched: put the original one next to the patcher' }
}

# the last byte we read must be inside the file (cut download)
if ($d.Length -lt 0x757000) { Fail 'Wow.exe est incomplet ou d''une autre version / Wow.exe is cut or from another version' }

function Off([uint32]$va) {
    $rva = $va - $base
    for ($i = 0; $i -lt $nsec; $i++) {
        $s  = $sh + 40 * $i
        $vs = U32 ($s + 8); $vaS = U32 ($s + 12); $rs = U32 ($s + 16); $rp = U32 ($s + 20)
        $sz = [Math]::Max($vs, $rs)
        if ($rva -ge $vaS -and $rva -lt ($vaS + $sz)) { return [int]($rva - $vaS + $rp) }
    }
    Fail ('adresse hors sections: 0x{0:X}' -f $va)
}

$OLD = [uint32]0x00B6B0D0
$NEW = [uint32]0x00DFD000
$refs = @(0x4E157D, 0x4E15B5, 0x4E16A3, 0x4E1C3A, 0x4E1E94, 0x4E20EE, 0x4E2127, 0x4E222A)

# 1) verify every byte we will touch BEFORE changing anything
foreach ($a in $refs) {
    if ((U32 (Off $a)) -ne $OLD) { Fail ('octets inattendus a 0x{0:X} : ce n''est pas un Wow.exe 12340 compatible / unexpected bytes: not a compatible 12340 Wow.exe' -f $a) }
}
$oMem  = Off 0x4E1C33
$oLoop = Off 0x4E1E98
$expMem  = [byte[]](0x68,0xB0,0x00,0x00,0x00)
$expLoop = [byte[]](0xC7,0x45,0xFC,0x16,0x00,0x00,0x00)
for ($k = 0; $k -lt 5; $k++) { if ($d[$oMem + $k]  -ne $expMem[$k])  { Fail 'octets inattendus (memset) / unexpected bytes' } }
for ($k = 0; $k -lt 7; $k++) { if ($d[$oLoop + $k] -ne $expLoop[$k]) { Fail 'octets inattendus (boucle) / unexpected bytes' } }
$s = $sh + 40 * $nsec
for ($k = 0; $k -lt 40; $k++) { if ($d[$s + $k] -ne 0) { Fail 'pas de place pour une nouvelle section / no room for a new section' } }
$sizeOfImage = U32 ($opt + 56)
# new section goes right after the last one
$last = $sh + 40 * ($nsec - 1)
$lastEnd = (U32 ($last + 12)) + [Math]::Max((U32 ($last + 8)), (U32 ($last + 16)))
$lastEnd = [uint32]([Math]::Ceiling($lastEnd / 0x1000) * 0x1000)
if ($lastEnd -ne 0x9FD000 -or $sizeOfImage -ne 0x9FD000) { Fail 'disposition des sections inattendue / unexpected section layout' }
# signature check of the login screen files: file offset, ordinary bytes, bytes of the HD Wow.exe
$sig = @(
    @(0x415A25, '75', 'EB'),
    @(0x415A3F, '01', '03'),
    @(0x415A95, '01', '03'),
    @(0x415B46, '7F', 'EB'),
    @(0x415B5F, '83-C0-03-5E-8B-E5-5D', 'B8-03-00-00-00-EB-ED')
)
$todo = @()
foreach ($p in $sig) {
    $cur = [BitConverter]::ToString($d, $p[0], ($p[1].Length + 1) / 3)
    if ($cur -eq $p[1]) { $todo += ,$p }
    elseif ($cur -ne $p[2]) { Fail ('octets inconnus a 0x{0:X} ({1}) : ce Wow.exe a ete modifie par un autre outil. Prends le Wow.exe du client HD ChromieCraft ou un Wow.exe 12340 d''origine. / Unknown bytes: this Wow.exe was changed by another tool. Use the Wow.exe of the ChromieCraft HD client or an original 12340 one.' -f $p[0], $cur) }
}

# 2) patch (in memory)
foreach ($a in $refs) { W32 (Off $a) $NEW }
W32 ($oMem + 1) 0x200      # memset: 128 entries * 4 bytes
W32 ($oLoop + 3) 64        # clean-up loop: 64 races
$hdr = New-Object byte[] 40
[System.Text.Encoding]::ASCII.GetBytes('.ghrace').CopyTo($hdr, 0)
[BitConverter]::GetBytes([uint32]0x1000).CopyTo($hdr, 8)       # VirtualSize
[BitConverter]::GetBytes([uint32]0x9FD000).CopyTo($hdr, 12)    # VirtualAddress
[BitConverter]::GetBytes([uint32]3221225600).CopyTo($hdr, 36)  # uninitialised, read/write
$hdr.CopyTo($d, $s)
[BitConverter]::GetBytes([uint16]($nsec + 1)).CopyTo($d, $pe + 6)
W32 ($opt + 56) 0x9FE000   # SizeOfImage
foreach ($p in $todo) {
    $n = [byte[]]($p[2].Split('-') | ForEach-Object { [Convert]::ToByte($_, 16) })
    $n.CopyTo($d, $p[0])
}

# 3) write the NEW file only (first under a temporary name, so a failure leaves everything as it was)
$tmp = $dst + '.tmp'
$sha = [Security.Cryptography.SHA256]::Create()
if ((Test-Path -LiteralPath $dst) -and [BitConverter]::ToString($sha.ComputeHash([IO.File]::ReadAllBytes($dst))) -eq [BitConverter]::ToString($sha.ComputeHash([byte[]]$d))) {
    Write-Host 'OK : WowTurtle.exe est deja a jour. / OK: WowTurtle.exe is already up to date.' -ForegroundColor Green
    exit 0
}
$kept = $null
try {
    [System.IO.File]::WriteAllBytes($tmp, $d)
    if (Test-Path -LiteralPath $dst) {
        $kept = 'WowTurtle.exe.old_' + (Get-Date -Format 'yyyyMMdd_HHmmss')
        Move-Item -LiteralPath $dst -Destination (Join-Path $here $kept)
        Write-Host "Ancien WowTurtle.exe garde sous le nom / old WowTurtle.exe kept as: $kept"
    }
    Move-Item -LiteralPath $tmp -Destination $dst
} catch {
    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -ErrorAction SilentlyContinue }
    if ($kept -and -not (Test-Path -LiteralPath $dst) -and (Test-Path -LiteralPath (Join-Path $here $kept))) { Move-Item -LiteralPath (Join-Path $here $kept) -Destination $dst }
    Fail "impossible d'ecrire WowTurtle.exe : ferme le jeu ou sors-le de Program Files / cannot write WowTurtle.exe: close the game, or move it out of Program Files ($($_.Exception.Message))"
}
$h = (Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash
Write-Host ''
Write-Host 'OK : WowTurtle.exe cree. Wow.exe n''a pas ete touche. / OK: WowTurtle.exe created. Wow.exe was not touched.' -ForegroundColor Green
if ($todo.Count) {
    Write-Host 'Ton Wow.exe est ordinaire : il refusera patch-r.mpq ("login interface files are corrupt"). Lance toujours WowTurtle.exe.' -ForegroundColor Yellow
    Write-Host 'Your Wow.exe is an ordinary one: it will refuse patch-r.mpq ("login interface files are corrupt"). Always start WowTurtle.exe.' -ForegroundColor Yellow
}
Write-Host "SHA256 WowTurtle.exe : $h"
Write-Host 'Lance WowTurtle.exe pour jouer. / Start WowTurtle.exe to play.'
if (-not $SansPause) { Read-Host 'Entree pour fermer / Enter to close' | Out-Null }
