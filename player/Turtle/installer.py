#!/usr/bin/env python3
"""installer.py - same work as INSTALLER.bat, for Linux and macOS. Run it from the game folder:  python3 Turtle/installer.py"""
import filecmp
import os
import shutil
import subprocess
import sys

here = os.path.dirname(os.path.abspath(__file__))
game = os.path.dirname(here)


def find(folder, name):
    """a file or folder whatever its capitals, or None"""
    return next((os.path.join(folder, f) for f in sorted(os.listdir(folder)) if f.lower() == name.lower()), None)


data = find(game, 'Data')
if not find(game, 'Wow.exe') or not data:
    sys.exit('ERROR: Wow.exe is not here. Copy everything of PLAYER.zip into your game folder.')
for name in ('patch-r.mpq', 'patch-y.mpq'):
    if not find(data, name):
        sys.exit('ERROR: Data/%s is missing. Copy everything of PLAYER.zip into your game folder.' % name)
kind = 'hd' if find(data, 'patch-x.mpq') else 'normal'
print('1/3  Client', kind)
src, old, dst = os.path.join(here, 'patch-z-%s.turtle' % kind), find(data, 'patch-z.mpq'), os.path.join(data, 'patch-z.mpq')
if not old or not filecmp.cmp(src, old, shallow=False):
    shutil.copyfile(src, dst + '.tmp')
    if old:
        os.replace(old, os.path.join(here, 'patch-z-avant.bak'))
    os.replace(dst + '.tmp', dst)
print('2/3  Cache')
cache = find(game, 'Cache')
if cache and os.path.isdir(cache):
    shutil.rmtree(cache)
print('3/3  WowTurtle.exe', flush=True)
sys.exit(subprocess.call([sys.executable, os.path.join(here, 'TurtlePatcher.py'), game]))
