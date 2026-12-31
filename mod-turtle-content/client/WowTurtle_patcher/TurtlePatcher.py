#!/usr/bin/env python3
"""TurtlePatcher.py - creates WowTurtle.exe from Wow.exe (WoW 3.3.5a build 12340). For Linux and macOS.

Same result, byte for byte, as TurtlePatcher.ps1 on Windows. Needs Python 3.6 or later, nothing else.
    python3 TurtlePatcher.py [game folder]        (without a folder: the folder of this script)

Wow.exe is NEVER modified. What the copy changes is explained at the top of TurtlePatcher.ps1.
"""
import hashlib
import os
import shutil
import struct
import sys
import time

REFS = (0x4E157D, 0x4E15B5, 0x4E16A3, 0x4E1C3A, 0x4E1E94, 0x4E20EE, 0x4E2127, 0x4E222A)
OLD, NEW = 0x00B6B0D0, 0x00DFD000
# signature check of the login screen files: file offset, ordinary bytes, bytes of the HD Wow.exe
SIG = ((0x415A25, '75', 'EB'), (0x415A3F, '01', '03'), (0x415A95, '01', '03'), (0x415B46, '7F', 'EB'),
       (0x415B5F, '83C0035E8BE55D', 'B803000000EBED'))


def fail(text):
    print('\nERREUR / ERROR : %s' % text)
    print("Rien n'a ete modifie. / Nothing was changed.")
    sys.exit(1)


def find(folder, name):
    """the file's path whatever its capitals (Wow.exe, WoW.exe, wow.exe), or None"""
    exact = os.path.join(folder, name)
    if os.path.isfile(exact):
        return exact
    for f in sorted(os.listdir(folder)):
        if f.lower() == name.lower() and os.path.isfile(os.path.join(folder, f)):
            return os.path.join(folder, f)
    return None


def patch(data):
    """-> (bytes of WowTurtle.exe, was the Wow.exe an ordinary one?)"""
    d = bytearray(data)

    def u16(o):
        return struct.unpack_from('<H', d, o)[0]

    def u32(o):
        return struct.unpack_from('<I', d, o)[0]

    def w32(o, v):
        struct.pack_into('<I', d, o, v)

    if len(d) < 0x400 or d[:2] != b'MZ':
        fail("Wow.exe n'est pas un programme valide / Wow.exe is not a valid program")
    pe = u32(0x3C)
    if pe > len(d) - 0x200 or u32(pe) != 0x4550:
        fail('Wow.exe est abime (en-tete invalide) / Wow.exe is damaged (bad header)')
    if u16(pe + 4) != 0x14C:
        fail('Wow.exe est en 64 bits : il faut le Wow.exe 32 bits de 3.3.5a (12340) / '
             'this Wow.exe is 64-bit: the 32-bit 3.3.5a (12340) one is needed')
    nsec, opt = u16(pe + 6), pe + 24
    sh = opt + u16(pe + 20)
    base = u32(opt + 28)
    if base != 0x400000:
        fail("ce n'est pas un Wow.exe 3.3.5a (12340) 32 bits / not a 32-bit 3.3.5a (12340) Wow.exe")
    if any(bytes(d[sh + 40 * i:sh + 40 * i + 8]).rstrip(b'\0') == b'.ghrace' for i in range(nsec)):
        fail("ce Wow.exe est deja patche : remets le Wow.exe d'origine a cote du patcher / "
             'this Wow.exe is already patched: put the original one next to the patcher')
    if len(d) < 0x757000:
        fail("Wow.exe est incomplet ou d'une autre version / Wow.exe is cut or from another version")

    def off(va):
        rva = va - base
        for i in range(nsec):
            s = sh + 40 * i
            vs, start, rs, rp = struct.unpack_from('<4I', d, s + 8)
            if start <= rva < start + max(vs, rs):
                return rva - start + rp
        fail('adresse hors sections / address outside the sections: 0x%X' % va)

    # 1) verify every byte we will touch BEFORE changing anything
    for a in REFS:
        if u32(off(a)) != OLD:
            fail("octets inattendus a 0x%X : ce n'est pas un Wow.exe 12340 compatible / "
                 'unexpected bytes: not a compatible 12340 Wow.exe' % a)
    mem, loop = off(0x4E1C33), off(0x4E1E98)
    if d[mem:mem + 5] != bytes.fromhex('68B0000000'):
        fail('octets inattendus (memset) / unexpected bytes')
    if d[loop:loop + 7] != bytes.fromhex('C745FC16000000'):
        fail('octets inattendus (boucle) / unexpected bytes')
    s = sh + 40 * nsec
    if any(d[s:s + 40]):
        fail('pas de place pour une nouvelle section / no room for a new section')
    vs, start, rs = struct.unpack_from('<3I', d, sh + 40 * (nsec - 1) + 8)
    end = (start + max(vs, rs) + 0xFFF) // 0x1000 * 0x1000
    if end != 0x9FD000 or u32(opt + 56) != 0x9FD000:
        fail('disposition des sections inattendue / unexpected section layout')
    todo = []
    for o, plain, hd in SIG:
        cur = bytes(d[o:o + len(plain) // 2]).hex().upper()
        if cur == plain:
            todo.append((o, bytes.fromhex(hd)))
        elif cur != hd:
            fail("octets inconnus a 0x%X (%s) : ce Wow.exe a ete modifie par un autre outil. Prends le Wow.exe du client "
                 "HD ChromieCraft ou un Wow.exe 12340 d'origine. / Unknown bytes: this Wow.exe was changed by another tool. "
                 'Use the Wow.exe of the ChromieCraft HD client or an original 12340 one.' % (o, cur))

    # 2) patch (in memory)
    for a in REFS:
        w32(off(a), NEW)
    w32(mem + 1, 0x200)      # memset: 128 entries * 4 bytes
    w32(loop + 3, 64)        # clean-up loop: 64 races
    # new section: VirtualSize, VirtualAddress, uninitialised + read/write
    d[s:s + 40] = b'.ghrace\0' + struct.pack('<2I', 0x1000, 0x9FD000) + bytes(20) + struct.pack('<I', 0xC0000080)
    struct.pack_into('<H', d, pe + 6, nsec + 1)
    w32(opt + 56, 0x9FE000)  # SizeOfImage
    for o, new in todo:
        d[o:o + len(new)] = new
    return bytes(d), bool(todo)


def main():
    print('=== Turtle content - patcher WowTurtle.exe ===')
    here = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.abspath(__file__)))
    if not os.path.isdir(here):
        fail('dossier introuvable / folder not found: %s' % here)
    src = find(here, 'Wow.exe')
    if not src:
        fail('Wow.exe introuvable dans %s (mets ce patcher dans le dossier du jeu, ou donne ce dossier) / Wow.exe not found '
             '(put this patcher in the game folder, or give that folder: python3 TurtlePatcher.py /path/to/game)' % here)
    with open(src, 'rb') as f:
        new, ordinary = patch(f.read())

    # 3) write the NEW file only (first under a temporary name, so a failure leaves everything as it was)
    dst = os.path.join(here, 'WowTurtle.exe')
    old, tmp, kept = find(here, 'WowTurtle.exe'), dst + '.tmp', None
    try:
        with open(tmp, 'wb') as f:
            f.write(new)
        shutil.copymode(src, tmp)
        if old:
            kept = os.path.join(here, 'WowTurtle.exe.old_' + time.strftime('%Y%m%d_%H%M%S'))
            os.rename(old, kept)
            print('Ancien WowTurtle.exe garde sous le nom / old WowTurtle.exe kept as: %s' % os.path.basename(kept))
        os.rename(tmp, dst)
    except OSError as e:
        if os.path.exists(tmp):
            os.remove(tmp)
        if kept and os.path.exists(kept) and not os.path.exists(old):
            os.rename(kept, old)
        fail("impossible d'ecrire WowTurtle.exe : ferme le jeu et verifie tes droits sur le dossier / "
             'cannot write WowTurtle.exe: close the game and check your rights on the folder (%s)' % e.strerror)
    with open(dst, 'rb') as f:
        digest = hashlib.sha256(f.read()).hexdigest().upper()
    print("\nOK : WowTurtle.exe cree. Wow.exe n'a pas ete touche. / OK: WowTurtle.exe created. Wow.exe was not touched.")
    if ordinary:
        print('Ton Wow.exe est ordinaire : il refusera patch-r.mpq ("login interface files are corrupt"). '
              'Lance toujours WowTurtle.exe.')
        print('Your Wow.exe is an ordinary one: it will refuse patch-r.mpq ("login interface files are corrupt"). '
              'Always start WowTurtle.exe.')
    print('SHA256 WowTurtle.exe : %s' % digest)
    print('Lance WowTurtle.exe pour jouer. / Start WowTurtle.exe to play (for example: wine WowTurtle.exe).')


if __name__ == '__main__':
    main()
