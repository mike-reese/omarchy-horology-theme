"""Offline checks for the files used by Omarchy, using Python 3.11 or newer."""
import json
from pathlib import Path
import struct
import subprocess
import tomllib
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[1]
WALLPAPERS = ["1-escapement.png", "2-ideal-head.png", "3-orbit.png", "4-disegno.png", "5-atlas.png"]
COLORS = tomllib.loads((ROOT / "colors.toml").read_text())


def luminance(color):
    channels = [n / 255 for n in bytes.fromhex(color.removeprefix("#"))]
    linear = [n / 12.92 if n <= .04045 else ((n + .055) / 1.055) ** 2.4 for n in channels]
    return sum(c * weight for c, weight in zip(linear, (.2126, .7152, .0722)))


def contrast(text, fill):
    dark, light = sorted((luminance(text), luminance(fill)))
    return (light + .05) / (dark + .05)


class HorologyTest(unittest.TestCase):
    def test_first_install_and_wallpaper_order(self):
        walls = sorted((ROOT / "backgrounds").iterdir())
        self.assertEqual([path.name for path in walls], WALLPAPERS)
        for path in walls:
            with self.subTest(image=path.name), path.open("rb") as image:
                self.assertFalse(path.is_symlink())
                self.assertEqual(image.read(8), b"\x89PNG\r\n\x1a\n")
                self.assertEqual(image.read(8), b"\0\0\0\rIHDR")
                self.assertEqual(struct.unpack(">II", image.read(8)), (2560, 1440))
                image.seek(-8, 2)
                self.assertEqual(image.read(), b"IEND\xaeB\x60\x82")

    def test_bar_and_lock_match_the_active_border(self):
        bar = tomllib.loads((ROOT / "shell.bar.toml").read_text())
        lock = tomllib.loads((ROOT / "shell.lock.toml").read_text())
        self.assertEqual(COLORS["mode"], "dark")
        self.assertEqual(COLORS["background"], "#12161D")
        self.assertEqual(COLORS["hyprland_active_border"], "#C80828")
        self.assertEqual(bar["background"], COLORS["background"])
        self.assertEqual(bar["background-alpha"], 1)
        self.assertEqual(bar["active"], COLORS["hyprland_active_border"])
        self.assertEqual(lock["border-active"], bar["active"])
        self.assertGreaterEqual(contrast(bar["text"], bar["background"]), 7)
        self.assertGreaterEqual(contrast(bar["active"], bar["background"]), 3)
        self.assertGreaterEqual(contrast(lock["placeholder"], lock["background"]), 7)

    def test_terminal_ink_and_agent_edits(self):
        for name in "red green yellow blue magenta cyan foreground".split():
            for prefix in ("", "bright_"):
                ink = COLORS[prefix + name]
                for surface in ("background", "selection"):
                    with self.subTest(ink=ink, surface=surface):
                        self.assertGreaterEqual(contrast(ink, COLORS[surface]), 4.5)
        self.assertGreaterEqual(contrast(COLORS["muted"], COLORS["background"]), 4.5)
        self.assertGreaterEqual(contrast(COLORS["red"], "#4A221D"), 6)
        self.assertGreaterEqual(contrast(COLORS["green"], "#213A2B"), 6)

    def test_optional_shell_assets(self):
        extras = ROOT / "extras"
        dial = extras / "mike.horology"
        manifest = json.loads((dial / "manifest.json").read_text())
        self.assertEqual(manifest["id"], dial.name)
        self.assertTrue((dial / manifest["entryPoints"]["service"]).is_file())
        for image in ("sheared-didone-dark.svg", "orbit.svg"):
            self.assertTrue(ET.parse(dial / image).getroot().tag.endswith("}svg"))
        self.assertTrue((dial / "Dial.qml").is_file())
        self.assertTrue((extras / "LockView.qml").is_file())
        self.assertTrue((ROOT / "screensaver.txt").read_text().strip())
        subprocess.run(["bash", "-n", extras / "50-horology"], check=True)


if __name__ == "__main__":
    unittest.main()
