import plistlib
import tempfile
import unittest
from pathlib import Path

from gen import Theme, read_itermcolors_file, read_yaml_file


def iterm_gray(component: float) -> dict:
    return {
        "Red Component": component,
        "Green Component": component,
        "Blue Component": component,
        "Color Space": "sRGB",
    }


class CursorFallbackTests(unittest.TestCase):
    def assert_cursor_is_foreground(self, theme: Theme) -> None:
        foreground = theme.colors["Foreground Color"]
        self.assertEqual(theme.colors["Cursor Color"], foreground)
        self.assertEqual(theme.colors["Cursor Guide Color"], foreground)

    def test_yaml_theme_without_cursor(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory, "No Cursor.yml")
            path.write_text('background: "#101010"\nforeground: "#d0d0d0"\n', encoding="utf-8")
            self.assert_cursor_is_foreground(read_yaml_file(path))

    def test_itermcolors_theme_without_cursor(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory, "No Cursor.itermcolors")
            colors = {"Background Color": iterm_gray(0.0625), "Foreground Color": iterm_gray(0.8125)}
            path.write_bytes(plistlib.dumps(colors))
            self.assert_cursor_is_foreground(read_itermcolors_file(path))


if __name__ == "__main__":
    unittest.main()
