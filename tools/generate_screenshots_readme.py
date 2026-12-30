import pathlib
import os
import plistlib
from screenshot_gen.helpers import (
    get_screenshot_filename,
)

def calculate_brightness(r, g, b):
    """Calculates the relative brightness according to the W3C formula."""
    return 0.2126 * r + 0.7152 * g + 0.0722 * b

# This goes through all *.itemcolors and sorts them into
# light_themes and dark_themes
# Each item of that array is a tuple:
# (filename_without_suffix, screenshot filename)
def classify_itermcolors(directory="."):
    light_themes = []
    dark_themes = []

    for file in sorted(directory.glob("*.itermcolors"), key=lambda entry: entry.name.lower()):
        screenshot_filename = get_screenshot_filename(file.with_suffix("").name)+ ".png"
        if screenshot_filename.startswith("builtin_"):
            # These ones didn't traditionally have screenshots
            continue
        with open(os.path.join(directory, file), "rb") as f:
            plist = plistlib.load(f)

            bg_color = plist.get("Background Color", {})
            r = bg_color.get("Red Component", 0)
            g = bg_color.get("Green Component", 0)
            b = bg_color.get("Blue Component", 0)

            brightness = calculate_brightness(r, g, b)

            if brightness > 0.5:
                light_themes.append((file.with_suffix(""), screenshot_filename))
            else:
                dark_themes.append((file.with_suffix(""), screenshot_filename))
    return (dark_themes, light_themes)

def generate_screenshots_readme():
    screenshots_path = pathlib.Path(__file__).parent.parent / "screenshots"
    assert screenshots_path.is_dir()
    schemes_path = pathlib.Path(__file__).parent.parent / "schemes"
    assert schemes_path.is_dir()

    dark_themes, light_themes = classify_itermcolors(schemes_path)

    # Write screenshots/README.md
    screenshots_readme_path = screenshots_path / "README.md"
    with screenshots_readme_path.open("w", encoding="utf-8") as outf:
        outf.write("""
## Screenshots

The screenshots are categorized.

- [Dark Themes](#darkthemes)
- [Light Themes](#lightthemes)

### Dark Themes<a name="darkthemes"></a>

<p align="right">(<a href="#readme-top">back to top</a>)</p>

""")
        outf.write("\n\n".join(f"### {f[0].name}\n\n![Screenshot](/screenshots/{f[1]})" for f in dark_themes))
        outf.write("""

### Light Themes<a name="lightthemes"></a>

<p align="right">(<a href="#readme-top">back to top</a>)</p>

""")
        outf.write("\n\n".join(f"### {f[0].name}\n\n![Screenshot](/screenshots/{f[1]})" for f in light_themes))
        outf.write("\n")
        print(f"{outf.name} written")

    # Read the newly written screenshots/README.md
    with screenshots_readme_path.open("r", encoding="utf-8") as f:
        screenshots_readme_content = f.read()

    # Update parent README.md
    parent_readme_path = pathlib.Path(__file__).parent.parent / "README.md"
    if parent_readme_path.exists():
        with parent_readme_path.open("r", encoding="utf-8") as f:
            parent_content = f.read()

        # Find the markers
        begin_marker = "<!-- SCREENSHOTS_BEGIN -->"
        end_marker = "<!-- SCREENSHOTS_END -->"
        begin_index = parent_content.find(begin_marker)
        end_index = parent_content.find(end_marker)

        if begin_index != -1 and end_index != -1 and begin_index < end_index:
            # Replace content between markers
            new_content = (
                parent_content[:begin_index + len(begin_marker)]
                + "\n"
                + screenshots_readme_content
                + parent_content[end_index:]
            )
            with parent_readme_path.open("w", encoding="utf-8") as f:
                f.write(new_content)
                print(f"{parent_readme_path} updated")
        else:
            print(f"Warning: Could not find {begin_marker} and {end_marker} in {parent_readme_path}")
    else:
        print(f"Warning: {parent_readme_path} does not exist")

if __name__ == "__main__":
    generate_screenshots_readme()
