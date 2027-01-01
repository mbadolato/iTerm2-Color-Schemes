[![Public beta. Our next-generation, interactive app is currently in beta! Come try it out at terminalthemes.com!](images/beta-banner.svg)](https://terminalthemes.com)

# iTerm Color Schemes

- [Intro](#intro)
- [Installation Instructions](#installation-instructions)
- [Contribute](#contribute)
- [Screenshots](#screenshots)
- [Credits](#credits)
- [Extra](#extra)
  - [Previewing color schemes](#previewing-color-schemes)
  - [X11 Installation](#x11-installation)
  - [Konsole color schemes](#konsole-color-schemes)
  - [Terminator color schemes](#terminator-color-schemes)
  - [Mac OS Terminal color schemes](#terminal-color-schemes)
  - [PuTTY color schemes](#putty-color-schemes)
  - [Xfce Terminal color schemes](#xfce-terminal-color-schemes)
  - [FreeBSD vt(4) color schemes](#freebsd-vt-color-schemes)
  - [MobaXterm color schemes](#mobaxterm-color-schemes)
  - [LXTerminal color schemes](#lxterminal-color-schemes)
  - [Visual Studio Code color schemes](#visual-studio-code-color-schemes)
  - [Windows Terminal color schemes](#windows-terminal-color-schemes)
  - [Alacritty color schemes](#alacritty-color-schemes)
  - [Ghostty color schemes](#ghostty-color-schemes)
  - [Otty color schemes](#otty-color-schemes)
  - [Termux color schemes](#termux-color-schemes)
  - [Generic color schemes](#generic-color-schemes)
  - [Vim color schemes](#vim-color-schemes)
  - [Machine-readable schemes (JSONL)](#machine-readable-schemes-jsonl)

## Intro

This is a set of color schemes for iTerm (aka iTerm2). It also includes ports to Terminal, Konsole, PuTTY, Xresources, XRDB, Remmina, Termite, XFCE, Tilda, FreeBSD VT, Terminator, Kitty, Ghostty, Otty, MobaXterm, LXTerminal, Microsoft's Windows Terminal, Visual Studio, Alacritty, Vim

Screenshots below and in the [screenshots](screenshots/) directory.

## Installation Instructions

There are 3 ways to install an iTerm theme:

- Direct way via keyboard shortcut:



  - Launch iTerm 2. Get the latest version at <a href="http://www.iterm2.com">iterm2.com</a>
  - Type CMD+i (⌘+i)
  - Navigate to **Colors** tab
  - Click on **Color Presets**
  - Click on **Import**
  - Click on the **schemes** folder
  - Select the **.itermcolors** profiles you would like to import
  - Click on **Color Presets** and choose a color scheme

- Via iTerm preferences (go to the same configuration location as above):

  - Launch iTerm 2. Get the latest version at <a href="http://www.iterm2.com">iterm2.com</a>
  - Click on **iTerm2** menu title
  - Select **Preferences...** option
  - Select **Profiles**
  - Navigate to **Colors** tab
  - Click on **Color Presets**
  - Click on **Import**
  - Select the .itermcolors file(s) of the [schemes](schemes/) you'd like to use \* Click on **Color Presets** and choose a color scheme

- Via Bash script

  - Launch iTerm 2. Get the latest version at <a href="http://www.iterm2.com">iterm2.com</a>
  - Run the following command:

  ```sh
  # Import all color schemes
  tools/import-scheme.sh schemes/*

  # Import all color schemes (verbose mode)
  tools/import-scheme.sh -v schemes/*

  # Import specific color schemes (quotations are needed for schemes with spaces in name)
  tools/import-scheme.sh 'schemes/SpaceGray Eighties.itermcolors' # by file path
  tools/import-scheme.sh 'SpaceGray Eighties'       # by scheme name
  tools/import-scheme.sh Molokai 'SpaceGray Eighties'     # import multiple
  ```

  - Restart iTerm 2. (Need to quit iTerm 2 to reload the configuration file.)

## Contribute

### Using Docker

If docker is installed, the script `generate-all.sh` will do most of the
steps described in [Prerequisites](#prerequisites), except for the instructions
related to `pyenv` as this is not required in a docker container dedicated to
generating the required files.

With docker, there is no need to install python and its dependencies on your
computer.

The remaining manual tasks are to update `README.md` to include your theme and
screenshot, and to update `CREDITS.md` to credit yourself for your contribution.

#### Debugging using Docker

In cases where new tools have to be tested, `./generate-all.sh debug` will start
an interactive terminal session inside the container.

### Prerequisites

1. For convenient work with generation scripts, it is recommended to install [pyenv](https://github.com/pyenv/pyenv).
2. Run `pyenv install` inside project folder to install python version from `.python-version` file.
3. Run `pip install -r requirements.txt` to install the project dependencies.

### How to add new theme

Have a great theme? Send it to me via a Pull Request!

#### Theme naming

Name source files exactly as the theme should be displayed. Use the human-readable
name — no slugification, no replacing spaces with underscores.

- iTerm2: `schemes/Your Theme Name.itermcolors`
- YAML: `yaml/Your Theme Name.yml` (see [yaml/README.md](/yaml/README.md))

Quote names with spaces in shell commands: `python3 tools/gen.py -s "Your Theme Name"`.

#### Have an iTerm theme?

1. Get your theme's`.itermcolors` file.
   - Launch iTerm 2
   - Type CMD+i (⌘+i)
   - Navigate to **Colors** tab
   - Click on **Color Presets**
   - Click on **Export**
   - Save the .itermcolors file
2. Put your theme file into `/schemes/`, named as you want it displayed.
   - `mv <your-itermcolors-file> schemes/"Your Theme Name.itermcolors"`

#### Have a theme in another format?

1. Convert it to the YAML format specified in [yaml/README.md](/yaml/README.md).
   This is an extension of the format supported by the [Gogh](https://github.com/Gogh-Co/Gogh/) project.
   - If it helps, you can use `tools/kitty_to_yaml.py` and `tools/ghostty_to_yaml.py`.
     These tools accept configuration file streamed into stdin, and output a YAML fragment to stdout.
2. Put the YAML file in `yaml/` as `Your Theme Name.yml`.

#### Test your theme

1. Generate other formats for your theme using the `gen.py` script.
   - `python3 tools/gen.py -s "Your Theme Name"`
2. Optionally check WCAG contrast (`.itermcolors` only; YAML themes must be generated first).
   - `python3 tools/wcag_check.py -s "Your Theme Name"`
   - Failing checks are OK — `gen.py` may adjust colors during generation to meet the minimum contrast threshold (1.75:1).
3. Generate a screenshot of your theme using the `screenshot_gen` tool.
   - `pushd tools && python3 -m screenshot_gen && popd`. This will generate new screenshots where they are missing.
   - If you have `oxipng` or `zopflipng` installed, the screenshot will be optimized for you.

#### Add a licence entry

1. Add an entry for your theme to `licenses.yml`, under its display name:

   ```yaml
   Your Theme Name:
     license: MIT
     source: https://github.com/you/your-theme
   ```

   - `license` is an [SPDX identifier](https://spdx.org/licenses/) or an SPDX expression of them, such as `MIT OR Apache-2.0`. Use `unknown` if there is no licence and `nonfree` if the licence does not allow redistribution.
   - `source` links to where the theme or its licence comes from (use `''` if there is none). An optional `note` can explain anything unusual.
2. Check the file with `python3 tools/check_licenses.py`. A pull request that adds a theme without an entry fails this check.

Scripts that add, rename or remove themes (such as the daily sync) can keep `licenses.yml` in step with `tools/set_license.py`, which leaves every other entry untouched and keeps the alphabetical order:

- `python3 tools/set_license.py set "Your Theme Name" --license MIT --source https://github.com/you/your-theme`
- `python3 tools/set_license.py rename "Old Name" "New Name"`
- `python3 tools/set_license.py remove "Old Name"`

#### Update `CREDITS.md` (optional)

1. Update `CREDITS.md` to credit yourself for your contribution.

### Packaging only redistributable themes

`licenses.yml` records the licence of every theme. Packagers who can only ship themes with a known open licence can generate that subset into a directory of their choice, leaving out every theme marked `unknown` or `nonfree`:

- `cd tools/ && python3 gen.py --redistributable -o /path/to/output`

Without `--redistributable` and `-o`, `gen.py` behaves as before and writes every theme into the repository.

### How to add new template

Do you want to convert existing iTerm themes to themes for your favorite terminal/editor/etc?

1. Get config file from your terminal/editor/etc.
2. Change actual colors in config to template placeholders from the list below.

```
  {{ Background_Color }}
  {{ Bold_Color }}
  {{ Cursor_Color }}
  {{ Cursor_Text_Color }}
  {{ Foreground_Color }}
  {{ Selected_Text_Color }}
  {{ Selection_Color }}
  {{ Ansi_0_Color }} // black
  {{ Ansi_1_Color }} // red
  {{ Ansi_2_Color }} // green
  {{ Ansi_3_Color }} // yellow
  {{ Ansi_4_Color }} // blue
  {{ Ansi_5_Color }} // magenta
  {{ Ansi_6_Color }} // cyan
  {{ Ansi_7_Color }} // white
  {{ Ansi_8_Color }} // bright black
  {{ Ansi_9_Color }} // bright red
  {{ Ansi_10_Color }} // bright green
  {{ Ansi_11_Color }} // bright yellow
  {{ Ansi_12_Color }} // bright blue
  {{ Ansi_13_Color }} // bright magenta
  {{ Ansi_14_Color }} // bright cyan
  {{ Ansi_15_Color }} // bright white

  Each color has these fields:
 - {{ Background_Color.hex }} for hex representation
 - {{ Background_Color.rgb }} for rgb representation as a "(r, g, b)" string
 - {{ Backgroun_Color.guint16 }} for guint16 representation

  Also you have access to this metadata fields:
 - {{ Guint16_Palette }} with a string containing all ansi colors as guint16 values
 - {{ Dark_Theme }} which contains a sign that the theme is dark
```

3. If you need a new value type for color, add it too `tools/converter.py`
4. Put your template file into `tool/templates`. A folder with schemas will be created based on the filename. And the file extension will remain with all generated ones. Example: `editor.ext` file will generate schemas as `editor/scheme_name.ext`
5. Generate all existing themes for all templates `cd tools/ && ./gen.py`. Or, if you only want to generate schemas for your template, you can use the `-t` flag.

- `./gen.py -t kitty`

6. If in the process you had to add new dependencies or update the version of python, do not forget to indicate this in `requirements.txt` or `.python-version`.

<!-- SCREENSHOTS_BEGIN -->

## Screenshots

The screenshots are categorized.

- [Dark Themes](#darkthemes)
- [Light Themes](#lightthemes)

### Dark Themes<a name="darkthemes"></a>

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### 0x96f Darker

![Screenshot](/screenshots/0x96f-darker.png)

### 0x96f Lighter

![Screenshot](/screenshots/0x96f-lighter.png)

### 0x96f

![Screenshot](/screenshots/0x96f.png)

### 12-bit Rainbow

![Screenshot](/screenshots/12-bit-rainbow.png)

### 13th Floor

![Screenshot](/screenshots/13th-floor.png)

### 1K Confetti

![Screenshot](/screenshots/1k-confetti.png)

### 3024 Night

![Screenshot](/screenshots/3024-night.png)

### 5150 Mode

![Screenshot](/screenshots/5150-mode.png)

### Aardvark Blue

![Screenshot](/screenshots/aardvark-blue.png)

### Aardvark Ink

![Screenshot](/screenshots/aardvark-ink.png)

### Abandoned

![Screenshot](/screenshots/abandoned.png)

### Abernathy

![Screenshot](/screenshots/abernathy.png)

### Acid Lime

![Screenshot](/screenshots/acid-lime.png)

### Adobe Moon

![Screenshot](/screenshots/adobe-moon.png)

### Adventure Time

![Screenshot](/screenshots/adventure-time.png)

### Adventure

![Screenshot](/screenshots/adventure.png)

### Adwaita Dark

![Screenshot](/screenshots/adwaita-dark.png)

### After Hours

![Screenshot](/screenshots/after-hours.png)

### Afterglow

![Screenshot](/screenshots/afterglow.png)

### Agave Dusk

![Screenshot](/screenshots/agave-dusk.png)

### Agent Smith

![Screenshot](/screenshots/agent-smith.png)

### Ainu Kaparamip (Dark)

![Screenshot](/screenshots/ainu-kaparamip-dark.png)

### Aizen Dark

![Screenshot](/screenshots/aizen-dark.png)

### Aizome Kachi (Dark)

![Screenshot](/screenshots/aizome-kachi-dark.png)

### Alien Blood

![Screenshot](/screenshots/alien-blood.png)

### All-Nighter

![Screenshot](/screenshots/all-nighter.png)

### AlxPro Dark

![Screenshot](/screenshots/alxpro-dark.png)

### Amber CRT Retro

![Screenshot](/screenshots/amber-crt-retro.png)

### Analog Heartbeat

![Screenshot](/screenshots/analog-heartbeat.png)

### Analog Heartbeat: Phosphor

![Screenshot](/screenshots/analog-heartbeat-phosphor.png)

### Analyzed Dark

![Screenshot](/screenshots/analyzed-dark.png)

### Andromeda

![Screenshot](/screenshots/andromeda.png)

### Apoc

![Screenshot](/screenshots/apoc.png)

### Apple Classic

![Screenshot](/screenshots/apple-classic.png)

### Apple System Colors

![Screenshot](/screenshots/apple-system-colors.png)

### Arcoiris

![Screenshot](/screenshots/arcoiris.png)

### Ardoise

![Screenshot](/screenshots/ardoise.png)

### Argonaut

![Screenshot](/screenshots/argonaut.png)

### Arizona Monsoon

![Screenshot](/screenshots/arizona-monsoon.png)

### Arthur

![Screenshot](/screenshots/arthur.png)

### Atelier Sulphurpool

![Screenshot](/screenshots/atelier-sulphurpool.png)

### Atlas Ragnarok

![Screenshot](/screenshots/atlas-ragnarok.png)

### Atom Ant

![Screenshot](/screenshots/atom-ant.png)

### Atom One Dark

![Screenshot](/screenshots/atom-one-dark.png)

### Atom

![Screenshot](/screenshots/atom.png)

### Aubergine Royale

![Screenshot](/screenshots/aubergine-royale.png)

### Aura Dark

![Screenshot](/screenshots/aura-dark.png)

### Aura

![Screenshot](/screenshots/aura.png)

### Aurora Drift

![Screenshot](/screenshots/aurora-drift.png)

### Aurora Pause

![Screenshot](/screenshots/aurora-pause.png)

### Aurora

![Screenshot](/screenshots/aurora.png)

### Autumn After Dark

![Screenshot](/screenshots/autumn-after-dark.png)

### Autumn Quilt

![Screenshot](/screenshots/autumn-quilt.png)

### Ayu Mirage

![Screenshot](/screenshots/ayu-mirage.png)

### Ayu

![Screenshot](/screenshots/ayu.png)

### Aztec Sunset

![Screenshot](/screenshots/aztec-sunset.png)

### Banana Blueberry

![Screenshot](/screenshots/banana-blueberry.png)

### Banana Buggies

![Screenshot](/screenshots/banana-buggies.png)

### Banana Vac

![Screenshot](/screenshots/banana-vac.png)

### Barbenheimer Bunker

![Screenshot](/screenshots/barbenheimer-bunker.png)

### Barbenheimer Nuclear Sunrise

![Screenshot](/screenshots/barbenheimer-nuclear-sunrise.png)

### Barrel Cactus

![Screenshot](/screenshots/barrel-cactus.png)

### Basalt & Brass

![Screenshot](/screenshots/basalt--brass.png)

### base16-icy

![Screenshot](/screenshots/base16-icy.png)

### Basileous Dark

![Screenshot](/screenshots/basileous-dark.png)

### Batman

![Screenshot](/screenshots/batman.png)

### Bauhaus Dark

![Screenshot](/screenshots/bauhaus-dark.png)

### Belafonte Night

![Screenshot](/screenshots/belafonte-night.png)

### Belfry

![Screenshot](/screenshots/belfry.png)

### Bengal Baluchari (Dark)

![Screenshot](/screenshots/bengal-baluchari-dark.png)

### Birds Of Paradise

![Screenshot](/screenshots/birds-of-paradise.png)

### Black Box Recorder

![Screenshot](/screenshots/black-box-recorder.png)

### Black Cat

![Screenshot](/screenshots/black-cat.png)

### Black Friday

![Screenshot](/screenshots/black-friday.png)

### Black Metal (Bathory)

![Screenshot](/screenshots/black-metal-bathory.png)

### Black Metal (Burzum)

![Screenshot](/screenshots/black-metal-burzum.png)

### Black Metal (Dark Funeral)

![Screenshot](/screenshots/black-metal-dark-funeral.png)

### Black Metal (Gorgoroth)

![Screenshot](/screenshots/black-metal-gorgoroth.png)

### Black Metal (Immortal)

![Screenshot](/screenshots/black-metal-immortal.png)

### Black Metal (Khold)

![Screenshot](/screenshots/black-metal-khold.png)

### Black Metal (Marduk)

![Screenshot](/screenshots/black-metal-marduk.png)

### Black Metal (Mayhem)

![Screenshot](/screenshots/black-metal-mayhem.png)

### Black Metal (Nile)

![Screenshot](/screenshots/black-metal-nile.png)

### Black Metal (Venom)

![Screenshot](/screenshots/black-metal-venom.png)

### Black Metal

![Screenshot](/screenshots/black-metal.png)

### Black Tie Starlight

![Screenshot](/screenshots/black-tie-starlight.png)

### Blade Runner

![Screenshot](/screenshots/blade-runner.png)

### Blazer

![Screenshot](/screenshots/blazer.png)

### Blood Black

![Screenshot](/screenshots/blood-black.png)

### Blood Dark

![Screenshot](/screenshots/blood-dark.png)

### Blood Moon

![Screenshot](/screenshots/blood-moon.png)

### Blood Soft

![Screenshot](/screenshots/blood-soft.png)

### Blue Berry Pie

![Screenshot](/screenshots/blue-berry-pie.png)

### Blue Dolphin

![Screenshot](/screenshots/blue-dolphin.png)

### Blue Hour Desk

![Screenshot](/screenshots/blue-hour-desk.png)

### Blue Matrix

![Screenshot](/screenshots/blue-matrix.png)

### Blue Pill

![Screenshot](/screenshots/blue-pill.png)

### Blue Ribbon Turkey

![Screenshot](/screenshots/blue-ribbon-turkey.png)

### Bluloco Dark

![Screenshot](/screenshots/bluloco-dark.png)

### Bobby B

![Screenshot](/screenshots/bobby-b.png)

### Bordeaux Bijou

![Screenshot](/screenshots/bordeaux-bijou.png)

### Borland

![Screenshot](/screenshots/borland.png)

### Box

![Screenshot](/screenshots/box.png)

### branch

![Screenshot](/screenshots/branch.png)

### Breeze

![Screenshot](/screenshots/breeze.png)

### Bright Lights

![Screenshot](/screenshots/bright-lights.png)

### Broadcast

![Screenshot](/screenshots/broadcast.png)

### Brogrammer

![Screenshot](/screenshots/brogrammer.png)

### Builtin Dark

![Screenshot](/screenshots/builtin-dark.png)

### Builtin Pastel Dark

![Screenshot](/screenshots/builtin-pastel-dark.png)

### Builtin Tango Dark

![Screenshot](/screenshots/builtin-tango-dark.png)

### Burnished Copper

![Screenshot](/screenshots/burnished-copper.png)

### C64

![Screenshot](/screenshots/c64.png)

### Calamity

![Screenshot](/screenshots/calamity.png)

### Caliche

![Screenshot](/screenshots/caliche.png)

### Callie

![Screenshot](/screenshots/callie.png)

### Campfire

![Screenshot](/screenshots/campfire.png)

### Candle in the Window

![Screenshot](/screenshots/candle-in-the-window.png)

### Candlelight

![Screenshot](/screenshots/candlelight.png)

### Candlelit Table

![Screenshot](/screenshots/candlelit-table.png)

### Canyon Shadow

![Screenshot](/screenshots/canyon-shadow.png)

### Canyon Walnut

![Screenshot](/screenshots/canyon-walnut.png)

### Carbon Bloom

![Screenshot](/screenshots/carbon-bloom.png)

### Carbonfox

![Screenshot](/screenshots/carbonfox.png)

### Catppuccin Frappe

![Screenshot](/screenshots/catppuccin-frappe.png)

### Catppuccin Macchiato

![Screenshot](/screenshots/catppuccin-macchiato.png)

### Catppuccin Mocha

![Screenshot](/screenshots/catppuccin-mocha.png)

### Catthode

![Screenshot](/screenshots/catthode.png)

### CGA

![Screenshot](/screenshots/cga.png)

### Chalk

![Screenshot](/screenshots/chalk.png)

### Chalkboard

![Screenshot](/screenshots/chalkboard.png)

### Challenger Deep

![Screenshot](/screenshots/challenger-deep.png)

### Charcoal

![Screenshot](/screenshots/charcoal.png)

### Chester

![Screenshot](/screenshots/chester.png)

### Cholla

![Screenshot](/screenshots/cholla.png)

### Ciapre

![Screenshot](/screenshots/ciapre.png)

### Cider Press

![Screenshot](/screenshots/cider-press.png)

### Cinnamon Cinema

![Screenshot](/screenshots/cinnamon-cinema.png)

### Citrus Ink

![Screenshot](/screenshots/citrus-ink.png)

### Citruszest

![Screenshot](/screenshots/citruszest.png)

### Claude Dark

![Screenshot](/screenshots/claude-dark.png)

### Clear Dark

![Screenshot](/screenshots/clear-dark.png)

### Clearsight Soft

![Screenshot](/screenshots/clearsight-soft.png)

### Clearsight

![Screenshot](/screenshots/clearsight.png)

### Clockwork Gold

![Screenshot](/screenshots/clockwork-gold.png)

### Clu

![Screenshot](/screenshots/clu.png)

### Coal in the Console

![Screenshot](/screenshots/coal-in-the-console.png)

### Cobalt Foundry

![Screenshot](/screenshots/cobalt-foundry.png)

### Cobalt Neon

![Screenshot](/screenshots/cobalt-neon.png)

### Cobalt Next Dark

![Screenshot](/screenshots/cobalt-next-dark.png)

### Cobalt Next Minimal

![Screenshot](/screenshots/cobalt-next-minimal.png)

### Cobalt Next

![Screenshot](/screenshots/cobalt-next.png)

### Cobalt Reverie

![Screenshot](/screenshots/cobalt-reverie.png)

### Cobalt2

![Screenshot](/screenshots/cobalt2.png)

### Cobweb

![Screenshot](/screenshots/cobweb.png)

### Code 2026 Dark

![Screenshot](/screenshots/code-2026-dark.png)

### Comma Club

![Screenshot](/screenshots/comma-club.png)

### Condo — Dancing to Miles

![Screenshot](/screenshots/condo----dancing-to-miles.png)

### Condo — Green and Purple Head

![Screenshot](/screenshots/condo----green-and-purple-head.png)

### Condo — Lost at Sea

![Screenshot](/screenshots/condo----lost-at-sea.png)

### Condo — Nude 33

![Screenshot](/screenshots/condo----nude-33.png)

### Condo — The Fallen Butler

![Screenshot](/screenshots/condo----the-fallen-butler.png)

### Condo — Untitled 1983

![Screenshot](/screenshots/condo----untitled-1983.png)

### Confetti Countdown

![Screenshot](/screenshots/confetti-countdown.png)

### Cool Night

![Screenshot](/screenshots/cool-night.png)

### Copper Canyon

![Screenshot](/screenshots/copper-canyon.png)

### Copper Cuvée

![Screenshot](/screenshots/copper-cuvee.png)

### Cornucopia

![Screenshot](/screenshots/cornucopia.png)

### Count Terminal

![Screenshot](/screenshots/count-terminal.png)

### Cranberry Sauce

![Screenshot](/screenshots/cranberry-sauce.png)

### Crayon Pony Fish

![Screenshot](/screenshots/crayon-pony-fish.png)

### CRT Afterglow

![Screenshot](/screenshots/crt-afterglow.png)

### CRT Amber

![Screenshot](/screenshots/crt-amber.png)

### Crufty

![Screenshot](/screenshots/crufty.png)

### Crypt Keeper

![Screenshot](/screenshots/crypt-keeper.png)

### Crystal Ball

![Screenshot](/screenshots/crystal-ball.png)

### Cursed VHS

![Screenshot](/screenshots/cursed-vhs.png)

### Cursor Dark

![Screenshot](/screenshots/cursor-dark.png)

### Cutie Pro

![Screenshot](/screenshots/cutie-pro.png)

### Cyberdyne

![Screenshot](/screenshots/cyberdyne.png)

### Cyberpunk Scarlet Protocol

![Screenshot](/screenshots/cyberpunk-scarlet-protocol.png)

### cyberpunk-icy

![Screenshot](/screenshots/cyberpunk-icy.png)

### Cyberpunk

![Screenshot](/screenshots/cyberpunk.png)

### Cypher

![Screenshot](/screenshots/cypher.png)

### Dalton Dark

![Screenshot](/screenshots/dalton-dark.png)

### Damson

![Screenshot](/screenshots/damson.png)

### Danger Island

![Screenshot](/screenshots/danger-island.png)

### Danqing Ink (Dark)

![Screenshot](/screenshots/danqing-ink-dark.png)

### Dark 2026

![Screenshot](/screenshots/dark-2026.png)

### Dark Modern

![Screenshot](/screenshots/dark-modern.png)

### Dark Pastel

![Screenshot](/screenshots/dark-pastel.png)

### Dark+

![Screenshot](/screenshots/dark.png)

### Darkermatrix

![Screenshot](/screenshots/darkermatrix.png)

### Darkmatrix

![Screenshot](/screenshots/darkmatrix.png)

### Darkside

![Screenshot](/screenshots/darkside.png)

### datum (dark)

![Screenshot](/screenshots/datum-dark.png)

### De Amaral — Alquimia Plata

![Screenshot](/screenshots/de-amaral----alquimia-plata.png)

### De Amaral — Cenit 2

![Screenshot](/screenshots/de-amaral----cenit-2.png)

### De Amaral — Lienzo B

![Screenshot](/screenshots/de-amaral----lienzo-b.png)

### De Amaral — Moya F

![Screenshot](/screenshots/de-amaral----moya-f.png)

### De Amaral — Nébula 8

![Screenshot](/screenshots/de-amaral----nebula-8.png)

### De Amaral — Pirámide D

![Screenshot](/screenshots/de-amaral----piramide-d.png)

### Dead Letter Office

![Screenshot](/screenshots/dead-letter-office.png)

### Deep Current

![Screenshot](/screenshots/deep-current.png)

### Deep In Purple

![Screenshot](/screenshots/deep-in-purple.png)

### Deep Laurel

![Screenshot](/screenshots/deep-laurel.png)

### Deep Orchard

![Screenshot](/screenshots/deep-orchard.png)

### Deep

![Screenshot](/screenshots/deep.png)

### Demuth — Calla Lilies

![Screenshot](/screenshots/demuth----calla-lilies.png)

### Desert Bloom

![Screenshot](/screenshots/desert-bloom.png)

### Desert Moon

![Screenshot](/screenshots/desert-moon.png)

### Desert Rose

![Screenshot](/screenshots/desert-rose.png)

### Desert Thunder

![Screenshot](/screenshots/desert-thunder.png)

### Desert

![Screenshot](/screenshots/desert.png)

### Detroit After Dark

![Screenshot](/screenshots/detroit-after-dark.png)

### Detuned

![Screenshot](/screenshots/detuned.png)

### Diary of a Lunatic

![Screenshot](/screenshots/diary-of-a-lunatic.png)

### Dimidium

![Screenshot](/screenshots/dimidium.png)

### Dimmed Monokai

![Screenshot](/screenshots/dimmed-monokai.png)

### Disco Diff

![Screenshot](/screenshots/disco-diff.png)

### Django Reborn Again

![Screenshot](/screenshots/django-reborn-again.png)

### Django Smooth

![Screenshot](/screenshots/django-smooth.png)

### Django

![Screenshot](/screenshots/django.png)

### Dogbody

![Screenshot](/screenshots/dogbody.png)

### Dogxi Misty

![Screenshot](/screenshots/dogxi-misty.png)

### Don't Panic

![Screenshot](/screenshots/dont-panic.png)

### Doom One

![Screenshot](/screenshots/doom-one.png)

### Doom Peacock

![Screenshot](/screenshots/doom-peacock.png)

### Dot Gov

![Screenshot](/screenshots/dot-gov.png)

### Dozer

![Screenshot](/screenshots/dozer.png)

### Dracula+ High Contrast

![Screenshot](/screenshots/dracula-high-contrast.png)

### Dracula+

![Screenshot](/screenshots/dracula.png)

### Dracula

![Screenshot](/screenshots/dracula.png)

### Dream Onward

![Screenshot](/screenshots/dream-onward.png)

### Dreidel Spin

![Screenshot](/screenshots/dreidel-spin.png)

### Driftwood

![Screenshot](/screenshots/driftwood.png)

### Duckbones

![Screenshot](/screenshots/duckbones.png)

### Duotone Dark

![Screenshot](/screenshots/duotone-dark.png)

### Dusk in Cashmere

![Screenshot](/screenshots/dusk-in-cashmere.png)

### Duskfox

![Screenshot](/screenshots/duskfox.png)

### Duskwater

![Screenshot](/screenshots/duskwater.png)

### Earthsong

![Screenshot](/screenshots/earthsong.png)

### Eclipse

![Screenshot](/screenshots/eclipse.png)

### Ectoplasm

![Screenshot](/screenshots/ectoplasm.png)

### Edo Cha (Dark)

![Screenshot](/screenshots/edo-cha-dark.png)

### Eight Bright Nights

![Screenshot](/screenshots/eight-bright-nights.png)

### Eight Hundred

![Screenshot](/screenshots/eight-hundred.png)

### Electric Mayhem

![Screenshot](/screenshots/electric-mayhem.png)

### Electric Voodoo

![Screenshot](/screenshots/electric-voodoo.png)

### Electron Highlighter

![Screenshot](/screenshots/electron-highlighter.png)

### Elegant

![Screenshot](/screenshots/elegant.png)

### Elemental

![Screenshot](/screenshots/elemental.png)

### Elementary

![Screenshot](/screenshots/elementary.png)

### Embark

![Screenshot](/screenshots/embark.png)

### Ember Peak

![Screenshot](/screenshots/ember-peak.png)

### Ember

![Screenshot](/screenshots/ember.png)

### Emberglass

![Screenshot](/screenshots/emberglass.png)

### Embers Dark

![Screenshot](/screenshots/embers-dark.png)

### Emerald Encore

![Screenshot](/screenshots/emerald-encore.png)

### Emerald Synth

![Screenshot](/screenshots/emerald-synth.png)

### ENCOM

![Screenshot](/screenshots/encom.png)

### Espresso Afterglow

![Screenshot](/screenshots/espresso-afterglow.png)

### Espresso Libre

![Screenshot](/screenshots/espresso-libre.png)

### Espresso

![Screenshot](/screenshots/espresso.png)

### Evening Iris

![Screenshot](/screenshots/evening-iris.png)

### Eventide

![Screenshot](/screenshots/eventide.png)

### Everblush

![Screenshot](/screenshots/everblush.png)

### Everforest Dark Hard

![Screenshot](/screenshots/everforest-dark-hard.png)

### Everforest Dark Med

![Screenshot](/screenshots/everforest-dark-med.png)

### Everforest Dark Soft

![Screenshot](/screenshots/everforest-dark-soft.png)

### Evergreen Escape

![Screenshot](/screenshots/evergreen-escape.png)

### Evergreen

![Screenshot](/screenshots/evergreen.png)

### everslate

![Screenshot](/screenshots/everslate.png)

### EVH FrankenTone

![Screenshot](/screenshots/evh-frankentone.png)

### eyesclosed

![Screenshot](/screenshots/eyesclosed.png)

### Fahrenheit

![Screenshot](/screenshots/fahrenheit.png)

### Fairyfloss

![Screenshot](/screenshots/fairyfloss.png)

### Farmhouse Dark

![Screenshot](/screenshots/farmhouse-dark.png)

### Festival of Bytes

![Screenshot](/screenshots/festival-of-bytes.png)

### Fideloper

![Screenshot](/screenshots/fideloper.png)

### Fig & Smoke

![Screenshot](/screenshots/fig--smoke.png)

### Firefly Traditional

![Screenshot](/screenshots/firefly-traditional.png)

### Firefox Dev

![Screenshot](/screenshots/firefox-dev.png)

### Fireside Feast

![Screenshot](/screenshots/fireside-feast.png)

### Firewatch

![Screenshot](/screenshots/firewatch.png)

### Fish Tank

![Screenshot](/screenshots/fish-tank.png)

### Flat

![Screenshot](/screenshots/flat.png)

### Flatland

![Screenshot](/screenshots/flatland.png)

### Flexoki Dark

![Screenshot](/screenshots/flexoki-dark.png)

### Floraverse

![Screenshot](/screenshots/floraverse.png)

### Flynt Dark

![Screenshot](/screenshots/flynt-dark.png)

### Forest Blue

![Screenshot](/screenshots/forest-blue.png)

### Forge Ember

![Screenshot](/screenshots/forge-ember.png)

### Forged in Steel

![Screenshot](/screenshots/forged-in-steel.png)

### Framer

![Screenshot](/screenshots/framer.png)

### Freak Show

![Screenshot](/screenshots/freak-show.png)

### Front End Delight

![Screenshot](/screenshots/front-end-delight.png)

### Fun Forrest

![Screenshot](/screenshots/fun-forrest.png)

### Galaxy

![Screenshot](/screenshots/galaxy.png)

### Galizur

![Screenshot](/screenshots/galizur.png)

### Ghost Circuit

![Screenshot](/screenshots/ghost-circuit.png)

### Ghostty Default Style Dark

![Screenshot](/screenshots/ghostty-default-style-dark.png)

### Gift Wrap Party

![Screenshot](/screenshots/gift-wrap-party.png)

### Gilded-Forest-Dark

![Screenshot](/screenshots/gilded-forest-dark.png)

### Gingerbread Debugger

![Screenshot](/screenshots/gingerbread-debugger.png)

### GitHub Dark Colorblind

![Screenshot](/screenshots/github-dark-colorblind.png)

### GitHub Dark Default

![Screenshot](/screenshots/github-dark-default.png)

### GitHub Dark Dimmed

![Screenshot](/screenshots/github-dark-dimmed.png)

### GitHub Dark High Contrast

![Screenshot](/screenshots/github-dark-high-contrast.png)

### GitHub Dark

![Screenshot](/screenshots/github-dark.png)

### GitLab Dark Grey

![Screenshot](/screenshots/gitlab-dark-grey.png)

### GitLab Dark

![Screenshot](/screenshots/gitlab-dark.png)

### Glacier

![Screenshot](/screenshots/glacier.png)

### Gleam Classic

![Screenshot](/screenshots/gleam-classic.png)

### Gleam

![Screenshot](/screenshots/gleam.png)

### Gotham Noir - Arkham Slate

![Screenshot](/screenshots/gotham-noir---arkham-slate.png)

### Gotham Noir - Batcomputer

![Screenshot](/screenshots/gotham-noir---batcomputer.png)

### Gotham Noir - Vengeance

![Screenshot](/screenshots/gotham-noir---vengeance.png)

### Gotham Noir - Year One

![Screenshot](/screenshots/gotham-noir---year-one.png)

### Grand Terminal

![Screenshot](/screenshots/grand-terminal.png)

### Grape

![Screenshot](/screenshots/grape.png)

### Graphite

![Screenshot](/screenshots/graphite.png)

### Grass

![Screenshot](/screenshots/grass.png)

### Graveyard Shift

![Screenshot](/screenshots/graveyard-shift.png)

### Gravy

![Screenshot](/screenshots/gravy.png)

### Great Hall

![Screenshot](/screenshots/great-hall.png)

### Green Bean Casserole

![Screenshot](/screenshots/green-bean-casserole.png)

### Green Phosphor CRT

![Screenshot](/screenshots/green-phosphor-crt.png)

### Green Screen

![Screenshot](/screenshots/green-screen.png)

### Grey Green

![Screenshot](/screenshots/grey-green.png)

### Grok Night

![Screenshot](/screenshots/grok-night.png)

### Gruber Darker Legacy

![Screenshot](/screenshots/gruber-darker-legacy.png)

### Gruber Darker

![Screenshot](/screenshots/gruber-darker.png)

### Gruvbox Dark Hard

![Screenshot](/screenshots/gruvbox-dark-hard.png)

### Gruvbox Dark

![Screenshot](/screenshots/gruvbox-dark.png)

### Gruvbox Material Dark

![Screenshot](/screenshots/gruvbox-material-dark.png)

### Gruvbox Material

![Screenshot](/screenshots/gruvbox-material.png)

### Guezwhoz

![Screenshot](/screenshots/guezwhoz.png)

### Gujarat Navratri (Dark)

![Screenshot](/screenshots/gujarat-navratri-dark.png)

### Hacktober

![Screenshot](/screenshots/hacktober.png)

### Hadal Bloom

![Screenshot](/screenshots/hadal-bloom.png)

### Happy New Year

![Screenshot](/screenshots/happy-new-year.png)

### Harbor Velvet

![Screenshot](/screenshots/harbor-velvet.png)

### Hardcore

![Screenshot](/screenshots/hardcore.png)

### Harper

![Screenshot](/screenshots/harper.png)

### Harvest Moon

![Screenshot](/screenshots/harvest-moon.png)

### Harvest Time Moon

![Screenshot](/screenshots/harvest-time-moon.png)

### Haunted House

![Screenshot](/screenshots/haunted-house.png)

### Havn Skumring

![Screenshot](/screenshots/havn-skumring.png)

### HaX0R Blue

![Screenshot](/screenshots/hax0r-blue.png)

### HaX0R Gr33N

![Screenshot](/screenshots/hax0r-gr33n.png)

### HaX0R R3D

![Screenshot](/screenshots/hax0r-r3d.png)

### Hearthside Pages

![Screenshot](/screenshots/hearthside-pages.png)

### Heeler

![Screenshot](/screenshots/heeler.png)

### Hellfire

![Screenshot](/screenshots/hellfire.png)

### High Ocean

![Screenshot](/screenshots/high-ocean.png)

### High Voltage Highway

![Screenshot](/screenshots/high-voltage-highway.png)

### Highway

![Screenshot](/screenshots/highway.png)

### Hipster Green

![Screenshot](/screenshots/hipster-green.png)

### Hivacruz

![Screenshot](/screenshots/hivacruz.png)

### Hmong Batik (Dark)

![Screenshot](/screenshots/hmong-batik-dark.png)

### HN After Dark

![Screenshot](/screenshots/hn-after-dark.png)

### Hocus Pocus

![Screenshot](/screenshots/hocus-pocus.png)

### Holi Night

![Screenshot](/screenshots/holi-night.png)

### Homebrew

![Screenshot](/screenshots/homebrew.png)

### Hopscotch.256

![Screenshot](/screenshots/hopscotch256.png)

### Hopscotch

![Screenshot](/screenshots/hopscotch.png)

### Horizon

![Screenshot](/screenshots/horizon.png)

### Hot Dog Stand

![Screenshot](/screenshots/hot-dog-stand.png)

### Hurtado

![Screenshot](/screenshots/hurtado.png)

### Hybrid

![Screenshot](/screenshots/hybrid.png)

### Hyper

![Screenshot](/screenshots/hyper.png)

### Hysterical Frequency

![Screenshot](/screenshots/hysterical-frequency.png)

### IBM 5153 CGA (Black)

![Screenshot](/screenshots/ibm-5153-cga-black.png)

### IBM 5153 CGA

![Screenshot](/screenshots/ibm-5153-cga.png)

### IC Green PPL

![Screenshot](/screenshots/ic-green-ppl.png)

### IC Orange PPL

![Screenshot](/screenshots/ic-orange-ppl.png)

### Iceberg Dark

![Screenshot](/screenshots/iceberg-dark.png)

### Idea

![Screenshot](/screenshots/idea.png)

### Idle Toes

![Screenshot](/screenshots/idle-toes.png)

### iglass Dark

![Screenshot](/screenshots/iglass-dark.png)

### Inkstone

![Screenshot](/screenshots/inkstone.png)

### IR Black

![Screenshot](/screenshots/ir-black.png)

### IRIX Console

![Screenshot](/screenshots/irix-console.png)

### IRIX Terminal

![Screenshot](/screenshots/irix-terminal.png)

### Isocon Dark

![Screenshot](/screenshots/isocon-dark.png)

### iTerm2 Dark Background

![Screenshot](/screenshots/iterm2-dark-background.png)

### iTerm2 Default

![Screenshot](/screenshots/iterm2-default.png)

### iTerm2 Pastel Dark Background

![Screenshot](/screenshots/iterm2-pastel-dark-background.png)

### iTerm2 Smoooooth

![Screenshot](/screenshots/iterm2-smoooooth.png)

### iTerm2 Solarized Dark

![Screenshot](/screenshots/iterm2-solarized-dark.png)

### iTerm2 Tango Dark

![Screenshot](/screenshots/iterm2-tango-dark.png)

### Jack O' Lantern

![Screenshot](/screenshots/jack-o-lantern.png)

### Jackie Brown

![Screenshot](/screenshots/jackie-brown.png)

### Japanesque

![Screenshot](/screenshots/japanesque.png)

### Jellybeans

![Screenshot](/screenshots/jellybeans.png)

### JetBrains Darcula

![Screenshot](/screenshots/jetbrains-darcula.png)

### JetBrains Islands Dark

![Screenshot](/screenshots/jetbrains-islands-dark.png)

### Jubi

![Screenshot](/screenshots/jubi.png)

### Jump Start

![Screenshot](/screenshots/jump-start.png)

### Jute Espresso

![Screenshot](/screenshots/jute-espresso.png)

### Kalaallisuut Qernertoq (Dark)

![Screenshot](/screenshots/kalaallisuut-qernertoq-dark.png)

### Kalamkari Indigo (Dark)

![Screenshot](/screenshots/kalamkari-indigo-dark.png)

### Kanagawa Dragon

![Screenshot](/screenshots/kanagawa-dragon.png)

### Kanagawa Wave

![Screenshot](/screenshots/kanagawa-wave.png)

### Kanagawabones

![Screenshot](/screenshots/kanagawabones.png)

### Kanso Ink

![Screenshot](/screenshots/kanso-ink.png)

### Kanso Mist

![Screenshot](/screenshots/kanso-mist.png)

### Kanso Zen

![Screenshot](/screenshots/kanso-zen.png)

### Karasu Night

![Screenshot](/screenshots/karasu-night.png)

### Karawang Industrial

![Screenshot](/screenshots/karawang-industrial.png)

### Karawang Sanggabuana

![Screenshot](/screenshots/karawang-sanggabuana.png)

### Karazuri Umi

![Screenshot](/screenshots/karazuri-umi.png)

### Karazuri Yoru

![Screenshot](/screenshots/karazuri-yoru.png)

### Karma Dark Dimmed

![Screenshot](/screenshots/karma-dark-dimmed.png)

### Karma Dark HC

![Screenshot](/screenshots/karma-dark-hc.png)

### Karma Dark

![Screenshot](/screenshots/karma-dark.png)

### Kashmir Nights

![Screenshot](/screenshots/kashmir-nights.png)

### Kashubia Zemia (Dark)

![Screenshot](/screenshots/kashubia-zemia-dark.png)

### Kente Cadence

![Screenshot](/screenshots/kente-cadence.png)

### Kerala Backwaters (Dark)

![Screenshot](/screenshots/kerala-backwaters-dark.png)

### Keys Ocean Sunset HC

![Screenshot](/screenshots/keys-ocean-sunset-hc.png)

### Keys Ocean Sunset

![Screenshot](/screenshots/keys-ocean-sunset.png)

### Kibble

![Screenshot](/screenshots/kibble.png)

### Kinara Glow

![Screenshot](/screenshots/kinara-glow.png)

### Kitty Default

![Screenshot](/screenshots/kitty-default.png)

### Kitty Low Contrast

![Screenshot](/screenshots/kitty-low-contrast.png)

### KIZZ

![Screenshot](/screenshots/kizz.png)

### Klein Void

![Screenshot](/screenshots/klein-void.png)

### Knafeh

![Screenshot](/screenshots/knafeh.png)

### Knurl Brass Dark

![Screenshot](/screenshots/knurl-brass-dark.png)

### Knurl Enamel Dark

![Screenshot](/screenshots/knurl-enamel-dark.png)

### Knurl Patina Dark

![Screenshot](/screenshots/knurl-patina-dark.png)

### Knurl Poster Dark

![Screenshot](/screenshots/knurl-poster-dark.png)

### Kolorit

![Screenshot](/screenshots/kolorit.png)

### Konsolas

![Screenshot](/screenshots/konsolas.png)

### Kujichagulia

![Screenshot](/screenshots/kujichagulia.png)

### Kurayami Original

![Screenshot](/screenshots/kurayami-original.png)

### Kurokula

![Screenshot](/screenshots/kurokula.png)

### Kwyjibo

![Screenshot](/screenshots/kwyjibo.png)

### Lab Fox

![Screenshot](/screenshots/lab-fox.png)

### Las Posadas Lanterns

![Screenshot](/screenshots/las-posadas-lanterns.png)

### Laser

![Screenshot](/screenshots/laser.png)

### Last Broadcast

![Screenshot](/screenshots/last-broadcast.png)

### Last Save of the Year

![Screenshot](/screenshots/last-save-of-the-year.png)

### Later This Evening

![Screenshot](/screenshots/later-this-evening.png)

### Laughing Loon

![Screenshot](/screenshots/laughing-loon.png)

### Lavandula

![Screenshot](/screenshots/lavandula.png)

### Lemon Graphite

![Screenshot](/screenshots/lemon-graphite.png)

### Liquid Carbon Transparent

![Screenshot](/screenshots/liquid-carbon-transparent.png)

### Liquid Carbon

![Screenshot](/screenshots/liquid-carbon.png)

### Lit Cell

![Screenshot](/screenshots/lit-cell.png)

### London Bonfire Night

![Screenshot](/screenshots/london-bonfire-night.png)

### London Embankment Dusk

![Screenshot](/screenshots/london-embankment-dusk.png)

### London Soho Night

![Screenshot](/screenshots/london-soho-night.png)

### Longest Night

![Screenshot](/screenshots/longest-night.png)

### Lovelace

![Screenshot](/screenshots/lovelace.png)

### Lucky Thirteen Hundred

![Screenshot](/screenshots/lucky-thirteen-hundred.png)

### Lumina Aurora Dark

![Screenshot](/screenshots/lumina-aurora-dark.png)

### Lumina Canopy Dark

![Screenshot](/screenshots/lumina-canopy-dark.png)

### Lumina Cherenkov Dark

![Screenshot](/screenshots/lumina-cherenkov-dark.png)

### Lumina Dusk Dark

![Screenshot](/screenshots/lumina-dusk-dark.png)

### Lumina Ember Dark

![Screenshot](/screenshots/lumina-ember-dark.png)

### Lumina Espresso Dark

![Screenshot](/screenshots/lumina-espresso-dark.png)

### Lumina Harbor Dark

![Screenshot](/screenshots/lumina-harbor-dark.png)

### Lumina Lagoon Dark

![Screenshot](/screenshots/lumina-lagoon-dark.png)

### Lumina Nebula Dark

![Screenshot](/screenshots/lumina-nebula-dark.png)

### Lumina Olive Dark

![Screenshot](/screenshots/lumina-olive-dark.png)

### Lumina Oxblood Dark

![Screenshot](/screenshots/lumina-oxblood-dark.png)

### Lumina Parchment Dark

![Screenshot](/screenshots/lumina-parchment-dark.png)

### Lumina Polaire Dark

![Screenshot](/screenshots/lumina-polaire-dark.png)

### Lumina Quartz Dark

![Screenshot](/screenshots/lumina-quartz-dark.png)

### Lumina Rayleigh Dark

![Screenshot](/screenshots/lumina-rayleigh-dark.png)

### Lumina Vitrail Dark

![Screenshot](/screenshots/lumina-vitrail-dark.png)

### Madman's Diary

![Screenshot](/screenshots/madmans-diary.png)

### Malachite Moon

![Screenshot](/screenshots/malachite-moon.png)

### Maple Glaze

![Screenshot](/screenshots/maple-glaze.png)

### Maple Jute

![Screenshot](/screenshots/maple-jute.png)

### Maramureș Zadie (Dark)

![Screenshot](/screenshots/maramures-zadie-dark.png)

### Mariana

![Screenshot](/screenshots/mariana.png)

### Material Dark

![Screenshot](/screenshots/material-dark.png)

### Material Darker

![Screenshot](/screenshots/material-darker.png)

### Material Design Colors

![Screenshot](/screenshots/material-design-colors.png)

### Material Ocean

![Screenshot](/screenshots/material-ocean.png)

### Mathias

![Screenshot](/screenshots/mathias.png)

### Matrix

![Screenshot](/screenshots/matrix.png)

### Matte Black

![Screenshot](/screenshots/matte-black.png)

### Maya Corte (Dark)

![Screenshot](/screenshots/maya-corte-dark.png)

### Mayflower

![Screenshot](/screenshots/mayflower.png)

### Medallion

![Screenshot](/screenshots/medallion.png)

### Melange Dark

![Screenshot](/screenshots/melange-dark.png)

### Mellifluous

![Screenshot](/screenshots/mellifluous.png)

### Mellow

![Screenshot](/screenshots/mellow.png)

### Merino Dark

![Screenshot](/screenshots/merino-dark.png)

### Mesa Blue

![Screenshot](/screenshots/mesa-blue.png)

### Mesa Twilight

![Screenshot](/screenshots/mesa-twilight.png)

### Mesila One

![Screenshot](/screenshots/mesila-one.png)

### Miami Heat

![Screenshot](/screenshots/miami-heat.png)

### Miasma

![Screenshot](/screenshots/miasma.png)

### Micro Ventures

![Screenshot](/screenshots/micro-ventures.png)

### Midnight Arcade

![Screenshot](/screenshots/midnight-arcade.png)

### Midnight Commit

![Screenshot](/screenshots/midnight-commit.png)

### Midnight In Mojave

![Screenshot](/screenshots/midnight-in-mojave.png)

### Midnight Rambler

![Screenshot](/screenshots/midnight-rambler.png)

### Midnight Tundra

![Screenshot](/screenshots/midnight-tundra.png)

### Midwinter Moss

![Screenshot](/screenshots/midwinter-moss.png)

### Mindcrime

![Screenshot](/screenshots/mindcrime.png)

### Mirage

![Screenshot](/screenshots/mirage.png)

### Misterioso

![Screenshot](/screenshots/misterioso.png)

### mistpine

![Screenshot](/screenshots/mistpine.png)

### Modus Vivendi Deuteranopia

![Screenshot](/screenshots/modus-vivendi-deuteranopia.png)

### Modus Vivendi Tinted

![Screenshot](/screenshots/modus-vivendi-tinted.png)

### Modus Vivendi Tritanopia

![Screenshot](/screenshots/modus-vivendi-tritanopia.png)

### Modus Vivendi

![Screenshot](/screenshots/modus-vivendi.png)

### Molokai

![Screenshot](/screenshots/molokai.png)

### Molten Core

![Screenshot](/screenshots/molten-core.png)

### Mona Lisa

![Screenshot](/screenshots/mona-lisa.png)

### Monet — Brume

![Screenshot](/screenshots/monet----brume.png)

### Monet — Crépuscule

![Screenshot](/screenshots/monet----crepuscule.png)

### Monet — Effet du Matin

![Screenshot](/screenshots/monet----effet-du-matin.png)

### Monet — Nymphéas

![Screenshot](/screenshots/monet----nympheas.png)

### Monet — Soleil Couchant

![Screenshot](/screenshots/monet----soleil-couchant.png)

### Monokai Classic

![Screenshot](/screenshots/monokai-classic.png)

### Monokai Pro Machine

![Screenshot](/screenshots/monokai-pro-machine.png)

### Monokai Pro Octagon

![Screenshot](/screenshots/monokai-pro-octagon.png)

### Monokai Pro Ristretto

![Screenshot](/screenshots/monokai-pro-ristretto.png)

### Monokai Pro Spectrum

![Screenshot](/screenshots/monokai-pro-spectrum.png)

### Monokai Pro

![Screenshot](/screenshots/monokai-pro.png)

### Monokai Remastered

![Screenshot](/screenshots/monokai-remastered.png)

### Monokai Soda

![Screenshot](/screenshots/monokai-soda.png)

### Monokai SublimeText

![Screenshot](/screenshots/monokai-sublimetext.png)

### Monokai Vivid

![Screenshot](/screenshots/monokai-vivid.png)

### Monospace Dark

![Screenshot](/screenshots/monospace-dark.png)

### Monsoon Mesa

![Screenshot](/screenshots/monsoon-mesa.png)

### Monster Mash

![Screenshot](/screenshots/monster-mash.png)

### Moonfly

![Screenshot](/screenshots/moonfly.png)

### Moonlit Graphite

![Screenshot](/screenshots/moonlit-graphite.png)

### Morocco Majorelle (Dark)

![Screenshot](/screenshots/morocco-majorelle-dark.png)

### Morocco Marrakech (Dark)

![Screenshot](/screenshots/morocco-marrakech-dark.png)

### Morocco Zellige (Dark)

![Screenshot](/screenshots/morocco-zellige-dark.png)

### Morpheus

![Screenshot](/screenshots/morpheus.png)

### Moss & Ember

![Screenshot](/screenshots/moss--ember.png)

### Moss Rose

![Screenshot](/screenshots/moss-rose.png)

### Mosslight

![Screenshot](/screenshots/mosslight.png)

### Motel Vacancy

![Screenshot](/screenshots/motel-vacancy.png)

### Mouse

![Screenshot](/screenshots/mouse.png)

### Moving Signals

![Screenshot](/screenshots/moving-signals.png)

### Mudhif Qir (Dark)

![Screenshot](/screenshots/mudhif-qir-dark.png)

### Mughal Night

![Screenshot](/screenshots/mughal-night.png)

### Mulberry Room

![Screenshot](/screenshots/mulberry-room.png)

### Mulberry Static

![Screenshot](/screenshots/mulberry-static.png)

### N0Tch2K

![Screenshot](/screenshots/n0tch2k.png)

### Nachtschicht

![Screenshot](/screenshots/nachtschicht.png)

### Ndebele Nzima (Dark)

![Screenshot](/screenshots/ndebele-nzima-dark.png)

### Nebuchadnezzar

![Screenshot](/screenshots/nebuchadnezzar.png)

### Nebula Drift

![Screenshot](/screenshots/nebula-drift.png)

### Neo

![Screenshot](/screenshots/neo.png)

### Neobones Dark

![Screenshot](/screenshots/neobones-dark.png)

### Neon Analog

![Screenshot](/screenshots/neon-analog.png)

### Neon Arcade

![Screenshot](/screenshots/neon-arcade.png)

### Neon Purple

![Screenshot](/screenshots/neon-purple.png)

### Neon Raincheck

![Screenshot](/screenshots/neon-raincheck.png)

### Neon Raincheck: After Hours

![Screenshot](/screenshots/neon-raincheck-after-hours.png)

### Neon

![Screenshot](/screenshots/neon.png)

### Neopolitan

![Screenshot](/screenshots/neopolitan.png)

### Nephrite Forest

![Screenshot](/screenshots/nephrite-forest.png)

### Nephrite Jade

![Screenshot](/screenshots/nephrite-jade.png)

### Neutron

![Screenshot](/screenshots/neutron.png)

### Nia by Night

![Screenshot](/screenshots/nia-by-night.png)

### Night Lion V1

![Screenshot](/screenshots/night-lion-v1.png)

### Night Lion V2

![Screenshot](/screenshots/night-lion-v2.png)

### Night Owl

![Screenshot](/screenshots/night-owl.png)

### Night Pharmacy

![Screenshot](/screenshots/night-pharmacy.png)

### Nightfall

![Screenshot](/screenshots/nightfall.png)

### Nightfox

![Screenshot](/screenshots/nightfox.png)

### Nightjar

![Screenshot](/screenshots/nightjar.png)

### Niji

![Screenshot](/screenshots/niji.png)

### No Clown Fiesta

![Screenshot](/screenshots/no-clown-fiesta.png)

### Noctis Azureus

![Screenshot](/screenshots/noctis-azureus.png)

### Noctis Bordo

![Screenshot](/screenshots/noctis-bordo.png)

### Noctis Minimus

![Screenshot](/screenshots/noctis-minimus.png)

### Noctis Obscuro

![Screenshot](/screenshots/noctis-obscuro.png)

### Noctis Sereno

![Screenshot](/screenshots/noctis-sereno.png)

### Noctis Uva

![Screenshot](/screenshots/noctis-uva.png)

### Noctis Viola

![Screenshot](/screenshots/noctis-viola.png)

### Noctis

![Screenshot](/screenshots/noctis.png)

### Nocturnal Winter

![Screenshot](/screenshots/nocturnal-winter.png)

### Nord Wave

![Screenshot](/screenshots/nord-wave.png)

### Nord

![Screenshot](/screenshots/nord.png)

### Nordfox

![Screenshot](/screenshots/nordfox.png)

### Northstar

![Screenshot](/screenshots/northstar.png)

### NOTT Nótt

![Screenshot](/screenshots/nott-nott.png)

### NOTT Rökkr

![Screenshot](/screenshots/nott-rokkr.png)

### November Night

![Screenshot](/screenshots/november-night.png)

### novmbr

![Screenshot](/screenshots/novmbr.png)

### Numbers Station

![Screenshot](/screenshots/numbers-station.png)

### Numix Dark

![Screenshot](/screenshots/numix-dark.png)

### Nvim Dark

![Screenshot](/screenshots/nvim-dark.png)

### Obsidian Afterhours

![Screenshot](/screenshots/obsidian-afterhours.png)

### Obsidian

![Screenshot](/screenshots/obsidian.png)

### Obsurdian

![Screenshot](/screenshots/obsurdian.png)

### Ocean

![Screenshot](/screenshots/ocean.png)

### Oceanic Material

![Screenshot](/screenshots/oceanic-material.png)

### Oceanic Next

![Screenshot](/screenshots/oceanic-next.png)

### Ocotillo

![Screenshot](/screenshots/ocotillo.png)

### Olive Grove

![Screenshot](/screenshots/olive-grove.png)

### Ollie

![Screenshot](/screenshots/ollie.png)

### One Dark Classic - Cool

![Screenshot](/screenshots/one-dark-classic---cool.png)

### One Dark Classic - Dark

![Screenshot](/screenshots/one-dark-classic---dark.png)

### One Dark Classic - Darker

![Screenshot](/screenshots/one-dark-classic---darker.png)

### One Dark Classic - Deep

![Screenshot](/screenshots/one-dark-classic---deep.png)

### One Dark Classic - Warm

![Screenshot](/screenshots/one-dark-classic---warm.png)

### One Dark Classic - Warmer

![Screenshot](/screenshots/one-dark-classic---warmer.png)

### One Dark Two

![Screenshot](/screenshots/one-dark-two.png)

### One Double Dark

![Screenshot](/screenshots/one-double-dark.png)

### One Half Dark

![Screenshot](/screenshots/one-half-dark.png)

### OneDark-Pro

![Screenshot](/screenshots/onedark-pro.png)

### Onenord

![Screenshot](/screenshots/onenord.png)

### Opaline

![Screenshot](/screenshots/opaline.png)

### OpenCode Dark

![Screenshot](/screenshots/opencode-dark.png)

### Operator Mono Dark

![Screenshot](/screenshots/operator-mono-dark.png)

### Outrun Electric

![Screenshot](/screenshots/outrun-electric.png)

### Overnight Slumber

![Screenshot](/screenshots/overnight-slumber.png)

### Overprint Night

![Screenshot](/screenshots/overprint-night.png)

### owl

![Screenshot](/screenshots/owl.png)

### Oxblood

![Screenshot](/screenshots/oxblood.png)

### Oxide

![Screenshot](/screenshots/oxide.png)

### Oxocarbon Grey

![Screenshot](/screenshots/oxocarbon-grey.png)

### Oxocarbon

![Screenshot](/screenshots/oxocarbon.png)

### Ozz's Blizzard

![Screenshot](/screenshots/ozzs-blizzard.png)

### Painted Desert

![Screenshot](/screenshots/painted-desert.png)

### Pale Night Hc

![Screenshot](/screenshots/pale-night-hc.png)

### Pandora

![Screenshot](/screenshots/pandora.png)

### Paper Crane: Midnight Ink

![Screenshot](/screenshots/paper-crane-midnight-ink.png)

### Paraiso Dark

![Screenshot](/screenshots/paraiso-dark.png)

### Paranoid Circuit

![Screenshot](/screenshots/paranoid-circuit.png)

### Patina Dark Soft

![Screenshot](/screenshots/patina-dark-soft.png)

### Patina Dark

![Screenshot](/screenshots/patina-dark.png)

### Patina Moss

![Screenshot](/screenshots/patina-moss.png)

### Patina

![Screenshot](/screenshots/patina.png)

### Paul Millr

![Screenshot](/screenshots/paul-millr.png)

### Peacock Soirée

![Screenshot](/screenshots/peacock-soiree.png)

### Pecan Pie

![Screenshot](/screenshots/pecan-pie.png)

### Pelton — Ahmi in Egypt

![Screenshot](/screenshots/pelton----ahmi-in-egypt.png)

### Pelton — Messengers

![Screenshot](/screenshots/pelton----messengers.png)

### Pelton — Orbits

![Screenshot](/screenshots/pelton----orbits.png)

### Pelton — Sea Change

![Screenshot](/screenshots/pelton----sea-change.png)

### Pelton — Tall Ginger

![Screenshot](/screenshots/pelton----tall-ginger.png)

### Pencil Dark

![Screenshot](/screenshots/pencil-dark.png)

### Penumbra Dark (Semantic 6)

![Screenshot](/screenshots/penumbra-dark-semantic-6.png)

### Penumbra Dark+ (Semantic 6)

![Screenshot](/screenshots/penumbra-dark-semantic-6.png)

### Penumbra Dark++ (Semantic 6)

![Screenshot](/screenshots/penumbra-dark-semantic-6.png)

### Penumbra Dark++

![Screenshot](/screenshots/penumbra-dark.png)

### Penumbra Dark+

![Screenshot](/screenshots/penumbra-dark.png)

### Penumbra Dark

![Screenshot](/screenshots/penumbra-dark.png)

### Peppermint

![Screenshot](/screenshots/peppermint.png)

### Peru Kulli (Dark)

![Screenshot](/screenshots/peru-kulli-dark.png)

### Peru Puka (Dark)

![Screenshot](/screenshots/peru-puka-dark.png)

### Petal & Flint

![Screenshot](/screenshots/petal--flint.png)

### Petrified

![Screenshot](/screenshots/petrified.png)

### Petrol Hours

![Screenshot](/screenshots/petrol-hours.png)

### Petrol Lagoon

![Screenshot](/screenshots/petrol-lagoon.png)

### Phala Green Dark

![Screenshot](/screenshots/phala-green-dark.png)

### Pharaoh's Voltage

![Screenshot](/screenshots/pharaohs-voltage.png)

### Phosglow

![Screenshot](/screenshots/phosglow.png)

### Pierre Dark

![Screenshot](/screenshots/pierre-dark.png)

### Pigment Ink

![Screenshot](/screenshots/pigment-ink.png)

### Pilgrim Hat

![Screenshot](/screenshots/pilgrim-hat.png)

### Pissed Off Pancakes

![Screenshot](/screenshots/pissed-off-pancakes.png)

### Pnevma

![Screenshot](/screenshots/pnevma.png)

### Podhale Kłobuk (Dark)

![Screenshot](/screenshots/podhale-klobuk-dark.png)

### Poimandres Darker

![Screenshot](/screenshots/poimandres-darker.png)

### Poimandres Storm

![Screenshot](/screenshots/poimandres-storm.png)

### Poimandres

![Screenshot](/screenshots/poimandres.png)

### Poison Apple

![Screenshot](/screenshots/poison-apple.png)

### Poltergeist

![Screenshot](/screenshots/poltergeist.png)

### Popping And Locking

![Screenshot](/screenshots/popping-and-locking.png)

### Possessed Toaster

![Screenshot](/screenshots/possessed-toaster.png)

### Powershell

![Screenshot](/screenshots/powershell.png)

### Presents Tense

![Screenshot](/screenshots/presents-tense.png)

### Prickly Pear

![Screenshot](/screenshots/prickly-pear.png)

### Prince of Barkness

![Screenshot](/screenshots/prince-of-barkness.png)

### Prince of Darkness

![Screenshot](/screenshots/prince-of-darkness.png)

### Prism

![Screenshot](/screenshots/prism.png)

### Prismatica

![Screenshot](/screenshots/prismatica.png)

### Pro

![Screenshot](/screenshots/pro.png)

### Pueblo Night

![Screenshot](/screenshots/pueblo-night.png)

### Pumpkin Patch

![Screenshot](/screenshots/pumpkin-patch.png)

### Pumpkin Pie

![Screenshot](/screenshots/pumpkin-pie.png)

### Pumpkin Spice

![Screenshot](/screenshots/pumpkin-spice.png)

### Punjab Phulkari (Dark)

![Screenshot](/screenshots/punjab-phulkari-dark.png)

### Puppet's Master

![Screenshot](/screenshots/puppets-master.png)

### Purple Portal

![Screenshot](/screenshots/purple-portal.png)

### Purple Rain

![Screenshot](/screenshots/purple-rain.png)

### Purplepeter

![Screenshot](/screenshots/purplepeter.png)

### Pyrokai

![Screenshot](/screenshots/pyrokai.png)

### Quiet Momentum

![Screenshot](/screenshots/quiet-momentum.png)

### RadicalReborn

![Screenshot](/screenshots/radicalreborn.png)

### Rain on Zinc

![Screenshot](/screenshots/rain-on-zinc.png)

### Rainbows and Unicorns Arcade

![Screenshot](/screenshots/rainbows-and-unicorns-arcade.png)

### Rainbows and Unicorns Den

![Screenshot](/screenshots/rainbows-and-unicorns-den.png)

### Rainbows and Unicorns EGA 85

![Screenshot](/screenshots/rainbows-and-unicorns-ega-85.png)

### Rainbows and Unicorns Mane

![Screenshot](/screenshots/rainbows-and-unicorns-mane.png)

### Rainbows and Unicorns Miami

![Screenshot](/screenshots/rainbows-and-unicorns-miami.png)

### Rainbows and Unicorns Sorbet

![Screenshot](/screenshots/rainbows-and-unicorns-sorbet.png)

### Rainbows and Unicorns VHS

![Screenshot](/screenshots/rainbows-and-unicorns-vhs.png)

### Rainbows and Unicorns Workbench

![Screenshot](/screenshots/rainbows-and-unicorns-workbench.png)

### Rainbows and Unicorns

![Screenshot](/screenshots/rainbows-and-unicorns.png)

### Rajasthan Blue City (Dark)

![Screenshot](/screenshots/rajasthan-blue-city-dark.png)

### Rapture

![Screenshot](/screenshots/rapture.png)

### Raycast Dark

![Screenshot](/screenshots/raycast-dark.png)

### Rebecca

![Screenshot](/screenshots/rebecca.png)

### Red Alert

![Screenshot](/screenshots/red-alert.png)

### Red Pill

![Screenshot](/screenshots/red-pill.png)

### Red Planet

![Screenshot](/screenshots/red-planet.png)

### Red Rock

![Screenshot](/screenshots/red-rock.png)

### Red Sands

![Screenshot](/screenshots/red-sands.png)

### Relaxed

![Screenshot](/screenshots/relaxed.png)

### Retro Legends

![Screenshot](/screenshots/retro-legends.png)

### Retro

![Screenshot](/screenshots/retro.png)

### Rhoads Insipired

![Screenshot](/screenshots/rhoads-insipired.png)

### Rhoads Legacy

![Screenshot](/screenshots/rhoads-legacy.png)

### Rhoads RR Black

![Screenshot](/screenshots/rhoads-rr-black.png)

### Rhoads Tribute

![Screenshot](/screenshots/rhoads-tribute.png)

### Ribbon & Return

![Screenshot](/screenshots/ribbon--return.png)

### Ride the Current

![Screenshot](/screenshots/ride-the-current.png)

### Riley — Cataract

![Screenshot](/screenshots/riley----cataract.png)

### Riley — Fall

![Screenshot](/screenshots/riley----fall.png)

### Riley — Ka

![Screenshot](/screenshots/riley----ka.png)

### Riley — Nataraja

![Screenshot](/screenshots/riley----nataraja.png)

### Riley — To a Summer's Day

![Screenshot](/screenshots/riley----to-a-summers-day.png)

### Rippedcasts

![Screenshot](/screenshots/rippedcasts.png)

### Roast Turkey

![Screenshot](/screenshots/roast-turkey.png)

### Rose Pine Moon

![Screenshot](/screenshots/rose-pine-moon.png)

### Rose Pine

![Screenshot](/screenshots/rose-pine.png)

### Rosewood Ink

![Screenshot](/screenshots/rosewood-ink.png)

### Rothko — Black and Gray

![Screenshot](/screenshots/rothko----black-and-gray.png)

### Rothko — Blue and Gray

![Screenshot](/screenshots/rothko----blue-and-gray.png)

### Rothko — Blue Divided by Blue

![Screenshot](/screenshots/rothko----blue-divided-by-blue.png)

### Rothko — Four Darks in Red

![Screenshot](/screenshots/rothko----four-darks-in-red.png)

### Rothko — No. 4

![Screenshot](/screenshots/rothko----no-4.png)

### Rothko — Untitled 1957

![Screenshot](/screenshots/rothko----untitled-1957.png)

### Rothko — Untitled 1969

![Screenshot](/screenshots/rothko----untitled-1969.png)

### Rouge 2

![Screenshot](/screenshots/rouge-2.png)

### Royal

![Screenshot](/screenshots/royal.png)

### Rudolph the Red-Nosed Renderer

![Screenshot](/screenshots/rudolph-the-red-nosed-renderer.png)

### Ryuuko

![Screenshot](/screenshots/ryuuko.png)

### Saffron Nightfall

![Screenshot](/screenshots/saffron-nightfall.png)

### Sage Stuffing

![Screenshot](/screenshots/sage-stuffing.png)

### Saguaro

![Screenshot](/screenshots/saguaro.png)

### Sakura

![Screenshot](/screenshots/sakura.png)

### Salem

![Screenshot](/screenshots/salem.png)

### Santa Syntax

![Screenshot](/screenshots/santa-syntax.png)

### Sapphire Marquee

![Screenshot](/screenshots/sapphire-marquee.png)

### Sardinia Orbace (Dark)

![Screenshot](/screenshots/sardinia-orbace-dark.png)

### Scabos Sand

![Screenshot](/screenshots/scabos-sand.png)

### Scarlet Protocol

![Screenshot](/screenshots/scarlet-protocol.png)

### Sea Shells

![Screenshot](/screenshots/sea-shells.png)

### Seafoam Pastel

![Screenshot](/screenshots/seafoam-pastel.png)

### Seance

![Screenshot](/screenshots/seance.png)

### Secret Squirrel

![Screenshot](/screenshots/secret-squirrel.png)

### Sedona

![Screenshot](/screenshots/sedona.png)

### SeedFlip Abyss

![Screenshot](/screenshots/seedflip-abyss.png)

### SeedFlip Canopy

![Screenshot](/screenshots/seedflip-canopy.png)

### SeedFlip Ember

![Screenshot](/screenshots/seedflip-ember.png)

### SeedFlip Inkwell

![Screenshot](/screenshots/seedflip-inkwell.png)

### SeedFlip Nightfall

![Screenshot](/screenshots/seedflip-nightfall.png)

### SeedFlip Phosphor

![Screenshot](/screenshots/seedflip-phosphor.png)

### SeedFlip Pulse

![Screenshot](/screenshots/seedflip-pulse.png)

### SeedFlip Ultraviolet

![Screenshot](/screenshots/seedflip-ultraviolet.png)

### SeedFlip Voltage

![Screenshot](/screenshots/seedflip-voltage.png)

### SeedFlip Wavelength

![Screenshot](/screenshots/seedflip-wavelength.png)

### Selenized Black

![Screenshot](/screenshots/selenized-black.png)

### Selenized Dark

![Screenshot](/screenshots/selenized-dark.png)

### Seoulbones Dark

![Screenshot](/screenshots/seoulbones-dark.png)

### Sequoia Monochrome Dark

![Screenshot](/screenshots/sequoia-monochrome-dark.png)

### Sequoia Moonlight Dark

![Screenshot](/screenshots/sequoia-moonlight-dark.png)

### Sequoia Retro Dark

![Screenshot](/screenshots/sequoia-retro-dark.png)

### Serendipity Midnight

![Screenshot](/screenshots/serendipity-midnight.png)

### Serendipity Sunset

![Screenshot](/screenshots/serendipity-sunset.png)

### Seti

![Screenshot](/screenshots/seti.png)

### Shades Of Purple

![Screenshot](/screenshots/shades-of-purple.png)

### Shaker Prussian (Dark)

![Screenshot](/screenshots/shaker-prussian-dark.png)

### Shaman

![Screenshot](/screenshots/shaman.png)

### Shuimo Night

![Screenshot](/screenshots/shuimo-night.png)

### Sierra Gold

![Screenshot](/screenshots/sierra-gold.png)

### Signal Ghost

![Screenshot](/screenshots/signal-ghost.png)

### Silent Empire

![Screenshot](/screenshots/silent-empire.png)

### Silent Night Shift

![Screenshot](/screenshots/silent-night-shift.png)

### SilkCircuit Glow

![Screenshot](/screenshots/silkcircuit-glow.png)

### SilkCircuit Neon

![Screenshot](/screenshots/silkcircuit-neon.png)

### SilkCircuit Soft

![Screenshot](/screenshots/silkcircuit-soft.png)

### SilkCircuit Vibrant

![Screenshot](/screenshots/silkcircuit-vibrant.png)

### Slate

![Screenshot](/screenshots/slate.png)

### Sleepy Hollow

![Screenshot](/screenshots/sleepy-hollow.png)

### Sleigh Ride

![Screenshot](/screenshots/sleigh-ride.png)

### SLOMP

![Screenshot](/screenshots/slomp.png)

### Smoke on the Terminal

![Screenshot](/screenshots/smoke-on-the-terminal.png)

### Smyck

![Screenshot](/screenshots/smyck.png)

### Snazzy Soft

![Screenshot](/screenshots/snazzy-soft.png)

### Snazzy

![Screenshot](/screenshots/snazzy.png)

### Snipe

![Screenshot](/screenshots/snipe.png)

### Soft Server

![Screenshot](/screenshots/soft-server.png)

### Solarized Darcula

![Screenshot](/screenshots/solarized-darcula.png)

### Solarized Dark Higher Contrast

![Screenshot](/screenshots/solarized-dark-higher-contrast.png)

### Solarized Dark Patched

![Screenshot](/screenshots/solarized-dark-patched.png)

### Solarized Osaka Night

![Screenshot](/screenshots/solarized-osaka-night.png)

### Sonokai

![Screenshot](/screenshots/sonokai.png)

### Sonoran Afterglow

![Screenshot](/screenshots/sonoran-afterglow.png)

### Sonoran Blue Hour

![Screenshot](/screenshots/sonoran-blue-hour.png)

### Sonoran Dusk

![Screenshot](/screenshots/sonoran-dusk.png)

### Sour Grapes

![Screenshot](/screenshots/sour-grapes.png)

### Spacedust

![Screenshot](/screenshots/spacedust.png)

### Spacegray Bright

![Screenshot](/screenshots/spacegray-bright.png)

### Spacegray Eighties Dull

![Screenshot](/screenshots/spacegray-eighties-dull.png)

### Spacegray Eighties

![Screenshot](/screenshots/spacegray-eighties.png)

### Spacegray

![Screenshot](/screenshots/spacegray.png)

### Spiderman

![Screenshot](/screenshots/spiderman.png)

### Splits Clubhouse

![Screenshot](/screenshots/splits-clubhouse.png)

### Square

![Screenshot](/screenshots/square.png)

### Squirrelsong Dark

![Screenshot](/screenshots/squirrelsong-dark.png)

### Srcery

![Screenshot](/screenshots/srcery.png)

### Stag Dark

![Screenshot](/screenshots/stag-dark.png)

### Stairway Skies

![Screenshot](/screenshots/stairway-skies.png)

### Starlight

![Screenshot](/screenshots/starlight.png)

### Static Noir

![Screenshot](/screenshots/static-noir.png)

### Stillwater

![Screenshot](/screenshots/stillwater.png)

### Stone

![Screenshot](/screenshots/stone.png)

### Stranger Theme Dimension X

![Screenshot](/screenshots/stranger-theme-dimension-x.png)

### Stranger Theme Hawkins

![Screenshot](/screenshots/stranger-theme-hawkins.png)

### Stranger Theme Starcourt

![Screenshot](/screenshots/stranger-theme-starcourt.png)

### Stranger Theme The Lab

![Screenshot](/screenshots/stranger-theme-the-lab.png)

### Stranger Theme Tigers

![Screenshot](/screenshots/stranger-theme-tigers.png)

### Stranger Theme Upside Down

![Screenshot](/screenshots/stranger-theme-upside-down.png)

### Sublette

![Screenshot](/screenshots/sublette.png)

### Subliminal

![Screenshot](/screenshots/subliminal.png)

### Sugarplum Syntax

![Screenshot](/screenshots/sugarplum-syntax.png)

### Sugarplum

![Screenshot](/screenshots/sugarplum.png)

### Sumi Ink

![Screenshot](/screenshots/sumi-ink.png)

### Sumi Phosphor

![Screenshot](/screenshots/sumi-phosphor.png)

### Sundried

![Screenshot](/screenshots/sundried.png)

### Sunset Copper Relay

![Screenshot](/screenshots/sunset-copper-relay.png)

### Sunset Drive

![Screenshot](/screenshots/sunset-drive.png)

### Sunset Strip

![Screenshot](/screenshots/sunset-strip.png)

### Sweet Emotion

![Screenshot](/screenshots/sweet-emotion.png)

### Sweet Potato Casserole

![Screenshot](/screenshots/sweet-potato-casserole.png)

### Symfonic

![Screenshot](/screenshots/symfonic.png)

### Syncopation

![Screenshot](/screenshots/syncopation.png)

### Synthwave Alpha

![Screenshot](/screenshots/synthwave-alpha.png)

### Synthwave Everything

![Screenshot](/screenshots/synthwave-everything.png)

### Synthwave

![Screenshot](/screenshots/synthwave.png)

### Tailwind Dark

![Screenshot](/screenshots/tailwind-dark.png)

### Tamil Kolam (Dark)

![Screenshot](/screenshots/tamil-kolam-dark.png)

### Tanaka — Electric Dress

![Screenshot](/screenshots/tanaka----electric-dress.png)

### Tanaka — Gate of Hell

![Screenshot](/screenshots/tanaka----gate-of-hell.png)

### Tanaka — Thanks Sam

![Screenshot](/screenshots/tanaka----thanks-sam.png)

### Tanaka — The Void

![Screenshot](/screenshots/tanaka----the-void.png)

### Tank

![Screenshot](/screenshots/tank.png)

### Tearout

![Screenshot](/screenshots/tearout.png)

### Teerb

![Screenshot](/screenshots/teerb.png)

### Terafox

![Screenshot](/screenshots/terafox.png)

### Terminal Basic Dark

![Screenshot](/screenshots/terminal-basic-dark.png)

### Terminal Green 1999

![Screenshot](/screenshots/terminal-green-1999.png)

### TerminalStyles Christmas

![Screenshot](/screenshots/terminalstyles-christmas.png)

### TerminalStyles Golden Forest

![Screenshot](/screenshots/terminalstyles-golden-forest.png)

### TerminalStyles Octopus

![Screenshot](/screenshots/terminalstyles-octopus.png)

### TerminalStyles Phosphor

![Screenshot](/screenshots/terminalstyles-phosphor.png)

### TerminalStyles Skyline

![Screenshot](/screenshots/terminalstyles-skyline.png)

### TerminalStyles Sober

![Screenshot](/screenshots/terminalstyles-sober.png)

### Termius Dark

![Screenshot](/screenshots/termius-dark.png)

### Thankful Twilight

![Screenshot](/screenshots/thankful-twilight.png)

### Thayer Bright

![Screenshot](/screenshots/thayer-bright.png)

### The Adventures of Gulliver

![Screenshot](/screenshots/the-adventures-of-gulliver.png)

### The Fog

![Screenshot](/screenshots/the-fog.png)

### The Hillbilly Bears

![Screenshot](/screenshots/the-hillbilly-bears.png)

### The Hulk

![Screenshot](/screenshots/the-hulk.png)

### The Matrix

![Screenshot](/screenshots/the-matrix.png)

### The Three Musketeers

![Screenshot](/screenshots/the-three-musketeers.png)

### The Waterfront

![Screenshot](/screenshots/the-waterfront.png)

### Thirteen

![Screenshot](/screenshots/thirteen.png)

### This One Goes to 11

![Screenshot](/screenshots/this-one-goes-to-11.png)

### Thyme After Rain

![Screenshot](/screenshots/thyme-after-rain.png)

### Tideglass

![Screenshot](/screenshots/tideglass.png)

### Tinacious Design Dark

![Screenshot](/screenshots/tinacious-design-dark.png)

### Tinsel Town

![Screenshot](/screenshots/tinsel-town.png)

### Token Dark

![Screenshot](/screenshots/token-dark.png)

### TokyoNight Moon

![Screenshot](/screenshots/tokyonight-moon.png)

### TokyoNight Night

![Screenshot](/screenshots/tokyonight-night.png)

### TokyoNight Storm

![Screenshot](/screenshots/tokyonight-storm.png)

### TokyoNight

![Screenshot](/screenshots/tokyonight.png)

### Tomorrow Night Blue

![Screenshot](/screenshots/tomorrow-night-blue.png)

### Tomorrow Night Bright

![Screenshot](/screenshots/tomorrow-night-bright.png)

### Tomorrow Night Burns

![Screenshot](/screenshots/tomorrow-night-burns.png)

### Tomorrow Night Eighties

![Screenshot](/screenshots/tomorrow-night-eighties.png)

### Tomorrow Night

![Screenshot](/screenshots/tomorrow-night.png)

### Towering Pines

![Screenshot](/screenshots/towering-pines.png)

### Toy Chest

![Screenshot](/screenshots/toy-chest.png)

### traffic

![Screenshot](/screenshots/traffic.png)

### Trapped in Amber

![Screenshot](/screenshots/trapped-in-amber.png)

### Treehouse

![Screenshot](/screenshots/treehouse.png)

### Trick or Treat

![Screenshot](/screenshots/trick-or-treat.png)

### Trinity

![Screenshot](/screenshots/trinity.png)

### Tumbling Stones

![Screenshot](/screenshots/tumbling-stones.png)

### Turkey Trot

![Screenshot](/screenshots/turkey-trot.png)

### Turquoise Trail

![Screenshot](/screenshots/turquoise-trail.png)

### Twilight

![Screenshot](/screenshots/twilight.png)

### Ubuntu

![Screenshot](/screenshots/ubuntu.png)

### Ujima Workshop

![Screenshot](/screenshots/ujima-workshop.png)

### Ultra Dark

![Screenshot](/screenshots/ultra-dark.png)

### Ultra Violent

![Screenshot](/screenshots/ultra-violent.png)

### Ultraviolet Hour

![Screenshot](/screenshots/ultraviolet-hour.png)

### Umoja Afterglow

![Screenshot](/screenshots/umoja-afterglow.png)

### Unalive 'Em All

![Screenshot](/screenshots/unalive-em-all.png)

### Undead

![Screenshot](/screenshots/undead.png)

### Under The Sea

![Screenshot](/screenshots/under-the-sea.png)

### urban

![Screenshot](/screenshots/urban.png)

### Urple

![Screenshot](/screenshots/urple.png)

### Vacuum Tube

![Screenshot](/screenshots/vacuum-tube.png)

### Vague

![Screenshot](/screenshots/vague.png)

### Vaporwave Sunset

![Screenshot](/screenshots/vaporwave-sunset.png)

### Vaughn

![Screenshot](/screenshots/vaughn.png)

### Velvet Court

![Screenshot](/screenshots/velvet-court.png)

### Velvet Noel

![Screenshot](/screenshots/velvet-noel.png)

### Velvet Slate

![Screenshot](/screenshots/velvet-slate.png)

### Velvet Undertow

![Screenshot](/screenshots/velvet-undertow.png)

### Vercel

![Screenshot](/screenshots/vercel.png)

### Verdigris

![Screenshot](/screenshots/verdigris.png)

### Vesper

![Screenshot](/screenshots/vesper.png)

### Vibrant Ink

![Screenshot](/screenshots/vibrant-ink.png)

### Violet Dark

![Screenshot](/screenshots/violet-dark.png)

### Violite

![Screenshot](/screenshots/violite.png)

### Warm Burnout Dark

![Screenshot](/screenshots/warm-burnout-dark.png)

### Warm Neon

![Screenshot](/screenshots/warm-neon.png)

### Wasteland Terminal

![Screenshot](/screenshots/wasteland-terminal.png)

### Wez

![Screenshot](/screenshots/wez.png)

### Whimsy

![Screenshot](/screenshots/whimsy.png)

### Wild Charm Dark

![Screenshot](/screenshots/wild-charm-dark.png)

### Wild Cherry

![Screenshot](/screenshots/wild-cherry.png)

### Wilmersdorf

![Screenshot](/screenshots/wilmersdorf.png)

### Witches' Brew

![Screenshot](/screenshots/witches-brew.png)

### Witching Hour

![Screenshot](/screenshots/witching-hour.png)

### Wixárika Haramara (Dark)

![Screenshot](/screenshots/wixarika-haramara-dark.png)

### Wombat

![Screenshot](/screenshots/wombat.png)

### Wryan

![Screenshot](/screenshots/wryan.png)

### Wuxing Night

![Screenshot](/screenshots/wuxing-night.png)

### X Berlin

![Screenshot](/screenshots/x-berlin.png)

### X Bogota

![Screenshot](/screenshots/x-bogota.png)

### X Lahabana

![Screenshot](/screenshots/x-lahabana.png)

### X Miami

![Screenshot](/screenshots/x-miami.png)

### X Oslo

![Screenshot](/screenshots/x-oslo.png)

### X Paris

![Screenshot](/screenshots/x-paris.png)

### X Praha

![Screenshot](/screenshots/x-praha.png)

### X Tokio

![Screenshot](/screenshots/x-tokio.png)

### X

![Screenshot](/screenshots/x.png)

### Xcode Dark hc

![Screenshot](/screenshots/xcode-dark-hc.png)

### Xcode Dark

![Screenshot](/screenshots/xcode-dark.png)

### Xcode WWDC

![Screenshot](/screenshots/xcode-wwdc.png)

### Yolŋu Galawu (Dark)

![Screenshot](/screenshots/yolngu-galawu-dark.png)

### Yule Log On

![Screenshot](/screenshots/yule-log-on.png)

### Zacess Dark

![Screenshot](/screenshots/zacess-dark.png)

### Zacess Deep Contrast Dark

![Screenshot](/screenshots/zacess-deep-contrast-dark.png)

### Zacess High Contrast Dark

![Screenshot](/screenshots/zacess-high-contrast-dark.png)

### Zacess Warm Dark

![Screenshot](/screenshots/zacess-warm-dark.png)

### Zacess Yellow on Black

![Screenshot](/screenshots/zacess-yellow-on-black.png)

### Zalipie Sadza (Dark)

![Screenshot](/screenshots/zalipie-sadza-dark.png)

### Zenbones Dark

![Screenshot](/screenshots/zenbones-dark.png)

### Zenburn

![Screenshot](/screenshots/zenburn.png)

### Zenburned

![Screenshot](/screenshots/zenburned.png)

### Zenwritten Dark

![Screenshot](/screenshots/zenwritten-dark.png)

### Zoomie

![Screenshot](/screenshots/zoomie.png)

### Złotnica Aksamit (Dark)

![Screenshot](/screenshots/zlotnica-aksamit-dark.png)

### Łowicz Wycinanka (Dark)

![Screenshot](/screenshots/lowicz-wycinanka-dark.png)

### Ōmisoka Quiet

![Screenshot](/screenshots/omisoka-quiet.png)

### 🇺🇸 U.S. Air Force

![Screenshot](/screenshots/-us-air-force.png)

### 🇺🇸 U.S. Army

![Screenshot](/screenshots/-us-army.png)

### 🇺🇸 U.S. Marine Corps

![Screenshot](/screenshots/-us-marine-corps.png)

### 🇺🇸 U.S. Navy

![Screenshot](/screenshots/-us-navy.png)

### 🇺🇸 U.S. Space Force

![Screenshot](/screenshots/-us-space-force.png)

### Light Themes<a name="lightthemes"></a>

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### 3024 Day

![Screenshot](/screenshots/3024-day.png)

### Acoustic Alchemy

![Screenshot](/screenshots/acoustic-alchemy.png)

### Adwaita

![Screenshot](/screenshots/adwaita.png)

### Afterimage

![Screenshot](/screenshots/afterimage.png)

### Ainu Attus (Light)

![Screenshot](/screenshots/ainu-attus-light.png)

### Aizen Light

![Screenshot](/screenshots/aizen-light.png)

### Aizome Kamenozoki (Light)

![Screenshot](/screenshots/aizome-kamenozoki-light.png)

### Alabaster

![Screenshot](/screenshots/alabaster.png)

### Alpine Milk

![Screenshot](/screenshots/alpine-milk.png)

### AlxPro Light

![Screenshot](/screenshots/alxpro-light.png)

### Analyzed Light

![Screenshot](/screenshots/analyzed-light.png)

### Apple Pie

![Screenshot](/screenshots/apple-pie.png)

### Apple System Colors Light

![Screenshot](/screenshots/apple-system-colors-light.png)

### Apricot Margin

![Screenshot](/screenshots/apricot-margin.png)

### Arabian Knights

![Screenshot](/screenshots/arabian-knights.png)

### Atom One Light

![Screenshot](/screenshots/atom-one-light.png)

### Aubade

![Screenshot](/screenshots/aubade.png)

### Ayu Light

![Screenshot](/screenshots/ayu-light.png)

### Barbenheimer Dreamhouse

![Screenshot](/screenshots/barbenheimer-dreamhouse.png)

### Basileous Light

![Screenshot](/screenshots/basileous-light.png)

### Bauhaus Light

![Screenshot](/screenshots/bauhaus-light.png)

### Belafonte Day

![Screenshot](/screenshots/belafonte-day.png)

### Bengal Laal Paar (Light)

![Screenshot](/screenshots/bengal-laal-paar-light.png)

### Bingo

![Screenshot](/screenshots/bingo.png)

### Blood Light

![Screenshot](/screenshots/blood-light.png)

### Blue on Blue Hour

![Screenshot](/screenshots/blue-on-blue-hour.png)

### Blueprint

![Screenshot](/screenshots/blueprint.png)

### Bluloco Light

![Screenshot](/screenshots/bluloco-light.png)

### Bone Yard

![Screenshot](/screenshots/bone-yard.png)

### Boxing Day Breather

![Screenshot](/screenshots/boxing-day-breather.png)

### Breadog

![Screenshot](/screenshots/breadog.png)

### Builtin Light

![Screenshot](/screenshots/builtin-light.png)

### Builtin Tango Light

![Screenshot](/screenshots/builtin-tango-light.png)

### Buttercup

![Screenshot](/screenshots/buttercup.png)

### Butternut Squash

![Screenshot](/screenshots/butternut-squash.png)

### Cactus Bloom

![Screenshot](/screenshots/cactus-bloom.png)

### Callie Light

![Screenshot](/screenshots/callie-light.png)

### Candy Cane

![Screenshot](/screenshots/candy-cane.png)

### Candy Corn

![Screenshot](/screenshots/candy-corn.png)

### Carbon Paper

![Screenshot](/screenshots/carbon-paper.png)

### Cassette Tape

![Screenshot](/screenshots/cassette-tape.png)

### Catppuccin Latte

![Screenshot](/screenshots/catppuccin-latte.png)

### Celadon Halo

![Screenshot](/screenshots/celadon-halo.png)

### Champagne Buffer

![Screenshot](/screenshots/champagne-buffer.png)

### Champagne

![Screenshot](/screenshots/champagne.png)

### Claude Light

![Screenshot](/screenshots/claude-light.png)

### Claude

![Screenshot](/screenshots/claude.png)

### Clay Notebook

![Screenshot](/screenshots/clay-notebook.png)

### Clear Light

![Screenshot](/screenshots/clear-light.png)

### Clear Paper

![Screenshot](/screenshots/clear-paper.png)

### Clearsight Light

![Screenshot](/screenshots/clearsight-light.png)

### CLRS

![Screenshot](/screenshots/clrs.png)

### Code 2026 Light

![Screenshot](/screenshots/code-2026-light.png)

### Coffee Theme

![Screenshot](/screenshots/coffee-theme.png)

### Cold Storage

![Screenshot](/screenshots/cold-storage.png)

### Condo — Couple on Blue Striped Chair

![Screenshot](/screenshots/condo----couple-on-blue-striped-chair.png)

### Coral Cameo

![Screenshot](/screenshots/coral-cameo.png)

### Corn

![Screenshot](/screenshots/corn.png)

### Cornflower Cloud

![Screenshot](/screenshots/cornflower-cloud.png)

### Cursor Light

![Screenshot](/screenshots/cursor-light.png)

### Danqing Paper (Light)

![Screenshot](/screenshots/danqing-paper-light.png)

### datum (light)

![Screenshot](/screenshots/datum-light.png)

### Dawnfox

![Screenshot](/screenshots/dawnfox.png)

### Daybreak

![Screenshot](/screenshots/daybreak.png)

### Daybreaker

![Screenshot](/screenshots/daybreaker.png)

### Dayfox

![Screenshot](/screenshots/dayfox.png)

### Daylight

![Screenshot](/screenshots/daylight.png)

### De Amaral — Bruma D1

![Screenshot](/screenshots/de-amaral----bruma-d1.png)

### Demuth — Buildings Lancaster

![Screenshot](/screenshots/demuth----buildings-lancaster.png)

### Demuth — End of the Parade

![Screenshot](/screenshots/demuth----end-of-the-parade.png)

### Demuth — My Egypt

![Screenshot](/screenshots/demuth----my-egypt.png)

### Demuth — Provincetown Dunes

![Screenshot](/screenshots/demuth----provincetown-dunes.png)

### Demuth — Sail in Two Movements

![Screenshot](/screenshots/demuth----sail-in-two-movements.png)

### Demuth — Welcome to Our City

![Screenshot](/screenshots/demuth----welcome-to-our-city.png)

### Desert Morning

![Screenshot](/screenshots/desert-morning.png)

### Drooper

![Screenshot](/screenshots/drooper.png)

### Earl Grey

![Screenshot](/screenshots/earl-grey.png)

### Edge Light

![Screenshot](/screenshots/edge-light.png)

### Edo Nezumi (Light)

![Screenshot](/screenshots/edo-nezumi-light.png)

### Electron Highlighter Day

![Screenshot](/screenshots/electron-highlighter-day.png)

### Everforest Light Hard

![Screenshot](/screenshots/everforest-light-hard.png)

### Everforest Light Med

![Screenshot](/screenshots/everforest-light-med.png)

### Everforest Light Soft

![Screenshot](/screenshots/everforest-light-soft.png)

### Farmhouse Light

![Screenshot](/screenshots/farmhouse-light.png)

### First Frost

![Screenshot](/screenshots/first-frost.png)

### Fleegle

![Screenshot](/screenshots/fleegle.png)

### Flexoki Light

![Screenshot](/screenshots/flexoki-light.png)

### Flynt Light

![Screenshot](/screenshots/flynt-light.png)

### Fresh Page Pending

![Screenshot](/screenshots/fresh-page-pending.png)

### Frostbyte

![Screenshot](/screenshots/frostbyte.png)

### Frosted Fern

![Screenshot](/screenshots/frosted-fern.png)

### Frostline

![Screenshot](/screenshots/frostline.png)

### Frosty the Snowterminal

![Screenshot](/screenshots/frosty-the-snowterminal.png)

### Gelt Trip

![Screenshot](/screenshots/gelt-trip.png)

### Gilded Porcelain

![Screenshot](/screenshots/gilded-porcelain.png)

### GitHub Light Colorblind

![Screenshot](/screenshots/github-light-colorblind.png)

### GitHub Light Default

![Screenshot](/screenshots/github-light-default.png)

### GitHub Light High Contrast

![Screenshot](/screenshots/github-light-high-contrast.png)

### GitHub

![Screenshot](/screenshots/github.png)

### GitLab Light

![Screenshot](/screenshots/gitlab-light.png)

### Glacier Mint

![Screenshot](/screenshots/glacier-mint.png)

### Glacier Sorbet

![Screenshot](/screenshots/glacier-sorbet.png)

### Golden Hush

![Screenshot](/screenshots/golden-hush.png)

### Golden Mischief

![Screenshot](/screenshots/golden-mischief.png)

### Golden Retriever Cream

![Screenshot](/screenshots/golden-retriever-cream.png)

### Golden Retriever Honey

![Screenshot](/screenshots/golden-retriever-honey.png)

### Golden Retriever Red

![Screenshot](/screenshots/golden-retriever-red.png)

### Golden Stocking

![Screenshot](/screenshots/golden-stocking.png)

### Great Pumpkin

![Screenshot](/screenshots/great-pumpkin.png)

### Grok Day

![Screenshot](/screenshots/grok-day.png)

### Gruvbox Light Hard

![Screenshot](/screenshots/gruvbox-light-hard.png)

### Gruvbox Light

![Screenshot](/screenshots/gruvbox-light.png)

### Gruvbox Material Light

![Screenshot](/screenshots/gruvbox-material-light.png)

### Guava Silk

![Screenshot](/screenshots/guava-silk.png)

### Gujarat Rann (Light)

![Screenshot](/screenshots/gujarat-rann-light.png)

### Havn Daggry

![Screenshot](/screenshots/havn-daggry.png)

### High Desert Snow

![Screenshot](/screenshots/high-desert-snow.png)

### Hmong Hemp (Light)

![Screenshot](/screenshots/hmong-hemp-light.png)

### HN Classic

![Screenshot](/screenshots/hn-classic.png)

### Holi Day

![Screenshot](/screenshots/holi-day.png)

### Horizon Bright

![Screenshot](/screenshots/horizon-bright.png)

### Horizons

![Screenshot](/screenshots/horizons.png)

### Hot Dog Stand (Mustard)

![Screenshot](/screenshots/hot-dog-stand-mustard.png)

### Iceberg Light

![Screenshot](/screenshots/iceberg-light.png)

### Icy Glacier

![Screenshot](/screenshots/icy-glacier.png)

### iglass Light

![Screenshot](/screenshots/iglass-light.png)

### Imani Dawn

![Screenshot](/screenshots/imani-dawn.png)

### Inside the Cabins

![Screenshot](/screenshots/inside-the-cabins.png)

### Isocon Light

![Screenshot](/screenshots/isocon-light.png)

### iTerm2 Light Background

![Screenshot](/screenshots/iterm2-light-background.png)

### iTerm2 Solarized Light

![Screenshot](/screenshots/iterm2-solarized-light.png)

### iTerm2 Tango Light

![Screenshot](/screenshots/iterm2-tango-light.png)

### JetCalm Light

![Screenshot](/screenshots/jetcalm-light.png)

### Jingle Bells

![Screenshot](/screenshots/jingle-bells.png)

### Juniper Glass

![Screenshot](/screenshots/juniper-glass.png)

### Kalaallisuut Qaqortoq (Light)

![Screenshot](/screenshots/kalaallisuut-qaqortoq-light.png)

### Kalamkari Cotton (Light)

![Screenshot](/screenshots/kalamkari-cotton-light.png)

### Kanagawa Lotus

![Screenshot](/screenshots/kanagawa-lotus.png)

### Kanso Pearl

![Screenshot](/screenshots/kanso-pearl.png)

### Karasu Snow

![Screenshot](/screenshots/karasu-snow.png)

### Karawang Pakisjaya

![Screenshot](/screenshots/karawang-pakisjaya.png)

### Karazuri Kami

![Screenshot](/screenshots/karazuri-kami.png)

### Karma Light Dimmed

![Screenshot](/screenshots/karma-light-dimmed.png)

### Karma Light HC

![Screenshot](/screenshots/karma-light-hc.png)

### Karma Light

![Screenshot](/screenshots/karma-light.png)

### Kashubia Niebò (Light)

![Screenshot](/screenshots/kashubia-niebo-light.png)

### Kerala Kasavu (Light)

![Screenshot](/screenshots/kerala-kasavu-light.png)

### Knurl Brass Light

![Screenshot](/screenshots/knurl-brass-light.png)

### Knurl Enamel Light

![Screenshot](/screenshots/knurl-enamel-light.png)

### Knurl Patina Light

![Screenshot](/screenshots/knurl-patina-light.png)

### Knurl Poster Light

![Screenshot](/screenshots/knurl-poster-light.png)

### Kuumba Canvas

![Screenshot](/screenshots/kuumba-canvas.png)

### Lagoon Letterpress

![Screenshot](/screenshots/lagoon-letterpress.png)

### Latke Break

![Screenshot](/screenshots/latke-break.png)

### Leftover Sandwich

![Screenshot](/screenshots/leftover-sandwich.png)

### Lemon Linen

![Screenshot](/screenshots/lemon-linen.png)

### Letterpress

![Screenshot](/screenshots/letterpress.png)

### Light 2026

![Screenshot](/screenshots/light-2026.png)

### Light Owl

![Screenshot](/screenshots/light-owl.png)

### Lilac Chandelier

![Screenshot](/screenshots/lilac-chandelier.png)

### Lilac Paper

![Screenshot](/screenshots/lilac-paper.png)

### Lit Cell Light

![Screenshot](/screenshots/lit-cell-light.png)

### London Columbia Road

![Screenshot](/screenshots/london-columbia-road.png)

### Lumina Aurora Light

![Screenshot](/screenshots/lumina-aurora-light.png)

### Lumina Canopy Light

![Screenshot](/screenshots/lumina-canopy-light.png)

### Lumina Cherenkov Light

![Screenshot](/screenshots/lumina-cherenkov-light.png)

### Lumina Dusk Light

![Screenshot](/screenshots/lumina-dusk-light.png)

### Lumina Ember Light

![Screenshot](/screenshots/lumina-ember-light.png)

### Lumina Espresso Light

![Screenshot](/screenshots/lumina-espresso-light.png)

### Lumina Harbor Light

![Screenshot](/screenshots/lumina-harbor-light.png)

### Lumina Lagoon Light

![Screenshot](/screenshots/lumina-lagoon-light.png)

### Lumina Nebula Light

![Screenshot](/screenshots/lumina-nebula-light.png)

### Lumina Olive Light

![Screenshot](/screenshots/lumina-olive-light.png)

### Lumina Oxblood Light

![Screenshot](/screenshots/lumina-oxblood-light.png)

### Lumina Parchment Light

![Screenshot](/screenshots/lumina-parchment-light.png)

### Lumina Polaire Light

![Screenshot](/screenshots/lumina-polaire-light.png)

### Lumina Quartz Light

![Screenshot](/screenshots/lumina-quartz-light.png)

### Lumina Rayleigh Light

![Screenshot](/screenshots/lumina-rayleigh-light.png)

### Lumina Vitrail Light

![Screenshot](/screenshots/lumina-vitrail-light.png)

### Lunar Dust

![Screenshot](/screenshots/lunar-dust.png)

### Man Page

![Screenshot](/screenshots/man-page.png)

### Maramureș Cânepă (Light)

![Screenshot](/screenshots/maramures-canepa-light.png)

### Mashed Potatoes

![Screenshot](/screenshots/mashed-potatoes.png)

### Matcha Zen

![Screenshot](/screenshots/matcha-zen.png)

### Material

![Screenshot](/screenshots/material.png)

### Mauve Mirage

![Screenshot](/screenshots/mauve-mirage.png)

### Maya Huipil (Light)

![Screenshot](/screenshots/maya-huipil-light.png)

### Mazao Morning

![Screenshot](/screenshots/mazao-morning.png)

### Melange Light

![Screenshot](/screenshots/melange-light.png)

### Merino Light

![Screenshot](/screenshots/merino-light.png)

### Mistletoe Mode

![Screenshot](/screenshots/mistletoe-mode.png)

### Modus Operandi Deuteranopia

![Screenshot](/screenshots/modus-operandi-deuteranopia.png)

### Modus Operandi Tinted

![Screenshot](/screenshots/modus-operandi-tinted.png)

### Modus Operandi Tritanopia

![Screenshot](/screenshots/modus-operandi-tritanopia.png)

### Modus Operandi

![Screenshot](/screenshots/modus-operandi.png)

### Monet — Lumière Dorée

![Screenshot](/screenshots/monet----lumiere-doree.png)

### Monet — Plein Soleil

![Screenshot](/screenshots/monet----plein-soleil.png)

### Monokai Pro Light Sun

![Screenshot](/screenshots/monokai-pro-light-sun.png)

### Monokai Pro Light

![Screenshot](/screenshots/monokai-pro-light.png)

### Monospace Light

![Screenshot](/screenshots/monospace-light.png)

### Moonwalk

![Screenshot](/screenshots/moonwalk.png)

### Moss Rose Light

![Screenshot](/screenshots/moss-rose-light.png)

### Mudhif Qasab (Light)

![Screenshot](/screenshots/mudhif-qasab-light.png)

### Mughal Wasli (Light)

![Screenshot](/screenshots/mughal-wasli-light.png)

### Ndebele Mhlophe (Light)

![Screenshot](/screenshots/ndebele-mhlophe-light.png)

### Neobones Light

![Screenshot](/screenshots/neobones-light.png)

### Nephrite Mint

![Screenshot](/screenshots/nephrite-mint.png)

### Newsprint Fog

![Screenshot](/screenshots/newsprint-fog.png)

### Night Owlish Light

![Screenshot](/screenshots/night-owlish-light.png)

### No Clown Fiesta Light

![Screenshot](/screenshots/no-clown-fiesta-light.png)

### Noctis Hibernus

![Screenshot](/screenshots/noctis-hibernus.png)

### Noctis Lilac

![Screenshot](/screenshots/noctis-lilac.png)

### Noctis Lux

![Screenshot](/screenshots/noctis-lux.png)

### Nord Light

![Screenshot](/screenshots/nord-light.png)

### North Pole Post Office

![Screenshot](/screenshots/north-pole-post-office.png)

### North Woods

![Screenshot](/screenshots/north-woods.png)

### NOTT Dagr

![Screenshot](/screenshots/nott-dagr.png)

### Novel

![Screenshot](/screenshots/novel.png)

### Nudisia

![Screenshot](/screenshots/nudisia.png)

### Numix Light

![Screenshot](/screenshots/numix-light.png)

### Nvim Light

![Screenshot](/screenshots/nvim-light.png)

### Oatmilk

![Screenshot](/screenshots/oatmilk.png)

### One Dark Classic - Cool Light

![Screenshot](/screenshots/one-dark-classic---cool-light.png)

### One Dark Classic - Darker Light

![Screenshot](/screenshots/one-dark-classic---darker-light.png)

### One Dark Classic - Deep Light

![Screenshot](/screenshots/one-dark-classic---deep-light.png)

### One Dark Classic - Light

![Screenshot](/screenshots/one-dark-classic---light.png)

### One Dark Classic - Warm Light

![Screenshot](/screenshots/one-dark-classic---warm-light.png)

### One Dark Classic - Warmer Light

![Screenshot](/screenshots/one-dark-classic---warmer-light.png)

### One Double Light

![Screenshot](/screenshots/one-double-light.png)

### One Half Light

![Screenshot](/screenshots/one-half-light.png)

### One More Candle

![Screenshot](/screenshots/one-more-candle.png)

### Onenord Light

![Screenshot](/screenshots/onenord-light.png)

### Opaline Hour

![Screenshot](/screenshots/opaline-hour.png)

### Open Sky

![Screenshot](/screenshots/open-sky.png)

### OpenCode Light

![Screenshot](/screenshots/opencode-light.png)

### Paper Crane

![Screenshot](/screenshots/paper-crane.png)

### Paper Tiger

![Screenshot](/screenshots/paper-tiger.png)

### Parchment

![Screenshot](/screenshots/parchment.png)

### Patina Lichen

![Screenshot](/screenshots/patina-lichen.png)

### Patina Light

![Screenshot](/screenshots/patina-light.png)

### Patina Stellar

![Screenshot](/screenshots/patina-stellar.png)

### Peach Parasol

![Screenshot](/screenshots/peach-parasol.png)

### Pearl Arcade

![Screenshot](/screenshots/pearl-arcade.png)

### Pelton — The Fountains

![Screenshot](/screenshots/pelton----the-fountains.png)

### Pelton — Winter

![Screenshot](/screenshots/pelton----winter.png)

### Pencil Light

![Screenshot](/screenshots/pencil-light.png)

### Penumbra Light (Semantic 6)

![Screenshot](/screenshots/penumbra-light-semantic-6.png)

### Penumbra Light

![Screenshot](/screenshots/penumbra-light.png)

### Peppermint Plot

![Screenshot](/screenshots/peppermint-plot.png)

### Periwinkle Postscript

![Screenshot](/screenshots/periwinkle-postscript.png)

### Piatto Light

![Screenshot](/screenshots/piatto-light.png)

### Pierre Light

![Screenshot](/screenshots/pierre-light.png)

### Pigment Paper

![Screenshot](/screenshots/pigment-paper.png)

### Pilgrim Linen

![Screenshot](/screenshots/pilgrim-linen.png)

### Pistachio Prive

![Screenshot](/screenshots/pistachio-prive.png)

### Podhale Sukno (Light)

![Screenshot](/screenshots/podhale-sukno-light.png)

### Poimandres White

![Screenshot](/screenshots/poimandres-white.png)

### Pomelo Terrace

![Screenshot](/screenshots/pomelo-terrace.png)

### Porcelain Field

![Screenshot](/screenshots/porcelain-field.png)

### Porcelain

![Screenshot](/screenshots/porcelain.png)

### Precious Pupp

![Screenshot](/screenshots/precious-pupp.png)

### Primary

![Screenshot](/screenshots/primary.png)

### Pro Light

![Screenshot](/screenshots/pro-light.png)

### Punjab Basant (Light)

![Screenshot](/screenshots/punjab-basant-light.png)

### Pyrokai Light

![Screenshot](/screenshots/pyrokai-light.png)

### Quiet Momentum Lavender

![Screenshot](/screenshots/quiet-momentum-lavender.png)

### Quiet Sage

![Screenshot](/screenshots/quiet-sage.png)

### Rainbows and Unicorns Paper White

![Screenshot](/screenshots/rainbows-and-unicorns-paper-white.png)

### Rajasthan Pink City (Light)

![Screenshot](/screenshots/rajasthan-pink-city-light.png)

### Raycast Light

![Screenshot](/screenshots/raycast-light.png)

### Redacted

![Screenshot](/screenshots/redacted.png)

### Returning Light

![Screenshot](/screenshots/returning-light.png)

### Rhoads Concord

![Screenshot](/screenshots/rhoads-concord.png)

### Rhoads LP

![Screenshot](/screenshots/rhoads-lp.png)

### Riley — Late Morning

![Screenshot](/screenshots/riley----late-morning.png)

### Riley — Red with Red 1

![Screenshot](/screenshots/riley----red-with-red-1.png)

### Rose Pine Dawn

![Screenshot](/screenshots/rose-pine-dawn.png)

### Rose Quartz Fizz

![Screenshot](/screenshots/rose-quartz-fizz.png)

### Rosewater

![Screenshot](/screenshots/rosewater.png)

### Royal Rhapsody

![Screenshot](/screenshots/royal-rhapsody.png)

### Safety Glass

![Screenshot](/screenshots/safety-glass.png)

### Saffron Sunday

![Screenshot](/screenshots/saffron-sunday.png)

### Saint Lucia Morning

![Screenshot](/screenshots/saint-lucia-morning.png)

### Sandstone Classic

![Screenshot](/screenshots/sandstone-classic.png)

### Sandstone Ink

![Screenshot](/screenshots/sandstone-ink.png)

### Sandstone Warm

![Screenshot](/screenshots/sandstone-warm.png)

### Sandstone

![Screenshot](/screenshots/sandstone.png)

### Sardinia Camisa (Light)

![Screenshot](/screenshots/sardinia-camisa-light.png)

### Sauber

![Screenshot](/screenshots/sauber.png)

### Sea Glass

![Screenshot](/screenshots/sea-glass.png)

### SeedFlip Amethyst

![Screenshot](/screenshots/seedflip-amethyst.png)

### SeedFlip Carbon

![Screenshot](/screenshots/seedflip-carbon.png)

### SeedFlip Coral

![Screenshot](/screenshots/seedflip-coral.png)

### SeedFlip Glacier

![Screenshot](/screenshots/seedflip-glacier.png)

### SeedFlip Ivory

![Screenshot](/screenshots/seedflip-ivory.png)

### Selenized Light

![Screenshot](/screenshots/selenized-light.png)

### Seoulbones Light

![Screenshot](/screenshots/seoulbones-light.png)

### Sequoia Monochrome Light

![Screenshot](/screenshots/sequoia-monochrome-light.png)

### Sequoia Moonlight Light

![Screenshot](/screenshots/sequoia-moonlight-light.png)

### Sequoia Retro Light

![Screenshot](/screenshots/sequoia-retro-light.png)

### Serendipity Morning

![Screenshot](/screenshots/serendipity-morning.png)

### Shaker Plaster (Light)

![Screenshot](/screenshots/shaker-plaster-light.png)

### Shirley's Shop

![Screenshot](/screenshots/shirleys-shop.png)

### Shokunin

![Screenshot](/screenshots/shokunin.png)

### Shuimo Day

![Screenshot](/screenshots/shuimo-day.png)

### SilkCircuit Dawn

![Screenshot](/screenshots/silkcircuit-dawn.png)

### Silver Shamash

![Screenshot](/screenshots/silver-shamash.png)

### Skylark

![Screenshot](/screenshots/skylark.png)

### Smartphone

![Screenshot](/screenshots/smartphone.png)

### Snorky

![Screenshot](/screenshots/snorky.png)

### Snowglobe Stories

![Screenshot](/screenshots/snowglobe-stories.png)

### Solar Flare

![Screenshot](/screenshots/solar-flare.png)

### Spring

![Screenshot](/screenshots/spring.png)

### Springfield Resident Hight Contrast

![Screenshot](/screenshots/springfield-resident-hight-contrast.png)

### Springfield Resident

![Screenshot](/screenshots/springfield-resident.png)

### Squintless

![Screenshot](/screenshots/squintless.png)

### Stardust Voltage

![Screenshot](/screenshots/stardust-voltage.png)

### Static Memory

![Screenshot](/screenshots/static-memory.png)

### Sumi Linen

![Screenshot](/screenshots/sumi-linen.png)

### Sun Bleached

![Screenshot](/screenshots/sun-bleached.png)

### Switch

![Screenshot](/screenshots/switch.png)

### Tailwind Light

![Screenshot](/screenshots/tailwind-light.png)

### Tamil Olai (Light)

![Screenshot](/screenshots/tamil-olai-light.png)

### Tanaka — Late Clarity

![Screenshot](/screenshots/tanaka----late-clarity.png)

### Tanaka — Neon District

![Screenshot](/screenshots/tanaka----neon-district.png)

### Tanaka — Red and Black

![Screenshot](/screenshots/tanaka----red-and-black.png)

### Tango Adapted

![Screenshot](/screenshots/tango-adapted.png)

### Tango Half Adapted

![Screenshot](/screenshots/tango-half-adapted.png)

### Terminal Basic

![Screenshot](/screenshots/terminal-basic.png)

### Termius Light

![Screenshot](/screenshots/termius-light.png)

### Terracotta Radio

![Screenshot](/screenshots/terracotta-radio.png)

### The Construct

![Screenshot](/screenshots/the-construct.png)

### The Great Road

![Screenshot](/screenshots/the-great-road.png)

### The New Adventures of Huckleberry Finn

![Screenshot](/screenshots/the-new-adventures-of-huckleberry-finn.png)

### The Oracle

![Screenshot](/screenshots/the-oracle.png)

### Thermal Receipt

![Screenshot](/screenshots/thermal-receipt.png)

### Tinacious Design Light

![Screenshot](/screenshots/tinacious-design-light.png)

### Token Light

![Screenshot](/screenshots/token-light.png)

### TokyoNight Day

![Screenshot](/screenshots/tokyonight-day.png)

### Tomorrow

![Screenshot](/screenshots/tomorrow.png)

### Tra La La

![Screenshot](/screenshots/tra-la-la.png)

### Ujamaa Market

![Screenshot](/screenshots/ujamaa-market.png)

### Unikitty

![Screenshot](/screenshots/unikitty.png)

### Vercel Light

![Screenshot](/screenshots/vercel-light.png)

### Vimbones

![Screenshot](/screenshots/vimbones.png)

### Violet Light

![Screenshot](/screenshots/violet-light.png)

### Wake Up Bell

![Screenshot](/screenshots/wake-up-bell.png)

### Warm Burnout Light

![Screenshot](/screenshots/warm-burnout-light.png)

### White Sands

![Screenshot](/screenshots/white-sands.png)

### Wild Charm Light

![Screenshot](/screenshots/wild-charm-light.png)

### Willow Grove

![Screenshot](/screenshots/willow-grove.png)

### Wishbone

![Screenshot](/screenshots/wishbone.png)

### Wisteria Waltz

![Screenshot](/screenshots/wisteria-waltz.png)

### Wixárika Wirikuta (Light)

![Screenshot](/screenshots/wixarika-wirikuta-light.png)

### Wuxing Day

![Screenshot](/screenshots/wuxing-day.png)

### X Helsinki

![Screenshot](/screenshots/x-helsinki.png)

### X London

![Screenshot](/screenshots/x-london.png)

### X Madrid

![Screenshot](/screenshots/x-madrid.png)

### Xcode Light hc

![Screenshot](/screenshots/xcode-light-hc.png)

### Xcode Light

![Screenshot](/screenshots/xcode-light.png)

### Y2K Chrome

![Screenshot](/screenshots/y2k-chrome.png)

### Yngwie's Strat

![Screenshot](/screenshots/yngwies-strat.png)

### Yolŋu Gapaṉ (Light)

![Screenshot](/screenshots/yolngu-gapan-light.png)

### Zacess Cream

![Screenshot](/screenshots/zacess-cream.png)

### Zacess Deep Contrast Light

![Screenshot](/screenshots/zacess-deep-contrast-light.png)

### Zacess High Contrast Light

![Screenshot](/screenshots/zacess-high-contrast-light.png)

### Zacess Light

![Screenshot](/screenshots/zacess-light.png)

### Zacess Warm Light

![Screenshot](/screenshots/zacess-warm-light.png)

### Zalipie Wapno (Light)

![Screenshot](/screenshots/zalipie-wapno-light.png)

### Zenbones

![Screenshot](/screenshots/zenbones.png)

### Zenwritten Light

![Screenshot](/screenshots/zenwritten-light.png)

### Złotnica Płótno (Light)

![Screenshot](/screenshots/zlotnica-plotno-light.png)

### Łowicz Kodra (Light)

![Screenshot](/screenshots/lowicz-kodra-light.png)

### 🇺🇸 U.S. Coast Guard

![Screenshot](/screenshots/-us-coast-guard.png)
<!-- SCREENSHOTS_END -->

## Credits

<p align="right">(<a href="#readme-top">back to top</a>)</p>

- The schemes [_Novel_](#novel), [_Espresso_](#espresso), [_Grass_](#grass), [_Homebrew_](#homebrew), [_Ocean_](#ocean), [_Pro_](#pro), [_Man Page_](#man-page), [_Red Sands_](#red-sands), and [_Terminal Basic_](#terminal-basic) are ports of the schemes of the same name included with the Mac Terminal application. All of Terminal's schemes have now been ported, with the exception of _Solid Colors_ (random backgrounds, which iTerm doesn't support) and _Aerogel_ (which is hideous).
- The schemes [_iTerm2 Default_](#iterm2-default), [_iTerm2 Dark Background_](#iterm2-dark-background), [_iTerm2 Light Background_](#iterm2-light-background), [_iTerm2 Pastel (Dark Background)_](#iterm2-pastel-dark-background), [_iTerm2 Smoooooth_](#iterm2-smoooooth), [_iTerm2 Solarized Dark_](#iterm2-solarized-dark), [_iTerm2 Solarized Light_](#iterm2-solarized-light), [_iTerm2 Tango Dark_](#iterm2-tango-dark), and [_iTerm2 Tango Light_](#iterm2-tango-light) are ports from the built-in color schemes of iTerm2 (current source is iTerm2 v3.4.19).
- Credits for all other themes are listed in [CREDITS.md](./CREDITS.md)

If there are other color schemes you'd like to see included, drop me a line!

## Extra

### X11 Installation

To install under the [X Window System](https://www.x.org/):

- Import the .xrdb file of the scheme you'd like to use:

  #include "/home/mbadolato/iTerm2-Color-Schemes/xrdb/Blazer.xrdb"

- Use the `#define`s provided by the imported .xrdb file:

  Rxvt*color0: Ansi_0_Color
  Rxvt*color1: Ansi_1_Color
  Rxvt*color2: Ansi_2_Color
  Rxvt*color3: Ansi_3_Color
  Rxvt*color4: Ansi_4_Color
  Rxvt*color5: Ansi_5_Color
  Rxvt*color6: Ansi_6_Color
  Rxvt*color7: Ansi_7_Color
  Rxvt*color8: Ansi_8_Color
  Rxvt*color9: Ansi_9_Color
  Rxvt*color10: Ansi_10_Color
  Rxvt*color11: Ansi_11_Color
  Rxvt*color12: Ansi_12_Color
  Rxvt*color13: Ansi_13_Color
  Rxvt*color14: Ansi_14_Color
  Rxvt*color15: Ansi_15_Color
  Rxvt*colorBD: Bold_Color
  Rxvt*colorIT: Italic_Color
  Rxvt*colorUL: Underline_Color
  Rxvt*foreground: Foreground_Color
  Rxvt*background: Background_Color
  Rxvt*cursorColor: Cursor_Color

  XTerm*color0: Ansi_0_Color
  XTerm*color1: Ansi_1_Color
  XTerm*color2: Ansi_2_Color
  XTerm*color3: Ansi_3_Color
  XTerm*color4: Ansi_4_Color
  XTerm*color5: Ansi_5_Color
  XTerm*color6: Ansi_6_Color
  XTerm*color7: Ansi_7_Color
  XTerm*color8: Ansi_8_Color
  XTerm*color9: Ansi_9_Color
  XTerm*color10: Ansi_10_Color
  XTerm*color11: Ansi_11_Color
  XTerm*color12: Ansi_12_Color
  XTerm*color13: Ansi_13_Color
  XTerm*color14: Ansi_14_Color
  XTerm*color15: Ansi_15_Color
  XTerm*colorBD: Bold_Color
  XTerm*colorIT: Italic_Color
  XTerm*colorUL: Underline_Color
  XTerm*foreground: Foreground_Color
  XTerm*background: Background_Color
  XTerm*cursorColor: Cursor_Color

- Store the above snippets in a file and pass it in:

  xrdb -merge YOUR_FILE_CONTAINING_ABOVE_SNIPPETS

- Open new XTerm or Rxvt windows to see the changes.

- Adapt this procedure to other terminals as needed.

### Terminator color schemes

Edit your Terminator configuration file (located in: `$HOME/.config/terminator/config`) and add the configurations for the theme(s) you'd like to use the `[profiles]` section. The `terminator/` directory contains the config snippets you'll need. Just paste the configurations into the `[profiles]` sections, and you're good to go!

At a minimum, this is all you need. You can customize the fonts and other aspects as well, if you wish. See the Terminator documentation for more details.

An example config file that includes the code snippet for the Symfonic theme would look like this:

```ini
[global_config]
 [keybindings]
 [profiles]
   [[default]]
  palette = "#1a1a1a:#f4005f:#98e024:#fa8419:#9d65ff:#f4005f:#58d1eb:#c4c5b5:#625e4c:#f4005f:#98e024:#e0d561:#9d65ff:#f4005f:#58d1eb:#f6f6ef"
  background_image = None
  use_system_font = False
  cursor_color = "#f6f7ec"
  foreground_color = "#c4c5b5"
  font = Source Code Pro Light 11
  background_color = "#1a1a1a"
   [[Symfonic]]
  palette = "#000000:#dc322f:#56db3a:#ff8400:#0084d4:#b729d9:#ccccff:#ffffff:#1b1d21:#dc322f:#56db3a:#ff8400:#0084d4:#b729d9:#ccccff:#ffffff"
  background_color = "#000000"
  cursor_color = "#dc322f"
  foreground_color = "#ffffff"
  background_image = None
 [layouts]
   [[default]]
  [[[child1]]]
    type = Terminal
    parent = window0
  [[[window0]]]
    type = Window
    parent = ""
 [plugins]
```

### Konsole color schemes

Copy the themes from the `konsole` directory to `$HOME/.config/konsole` (in some versions of KDE, the theme directory may be located at `$HOME/.local/share/konsole`), restart Konsole and choose your new theme from the profile preferences window.

If you want to make the themes available to all users, copy the .colorscheme files to `/usr/share/konsole`.

### Terminal color schemes

Just double click on selected theme in `terminal` directory

### PuTTY color schemes

#### New Session Method

This method creates a new blank session with JUST colors set properly.

Download the appropriate `colorscheme.reg` file and import the registry changes by right-clicking and choosing Merge. Choose "Yes" when prompted if you're sure. Color scheme will show up as a new PuTTY session with all defaults except entries at `Window > Colours > Adjust the precise colours PuTTY displays`.

#### Modify Session Method

This method modifies an existing session and changes JUST the color settings.

Download the appropriate `colorscheme.reg` file. Open the file with a text editor and change the color scheme portion (`Molokai` below) to match the session you want to modify:

```
[HKEY_CURRENT_USER\Software\SimonTatham\PuTTY\Sessions\Molokai]
- CHANGE TO (EXAMPLE) -
[HKEY_CURRENT_USER\Software\SimonTatham\PuTTY\Sessions\root@localhost]
```

**NOTE**: Some special characters will need to be changed to their Percent-encoded representation (IE, Space as `%20`). To quickly find the right session name view the top-level entries at `HKEY_CURRENT_USER\Software\SimonTatham\PuTTY\Sessions\` with `regedit.exe`.

#### Other PuTTY Recommendations

```
Window > Appearance
 Font: Consolas, bold, 14-point
 Font quality:
  ( ) Antialiased   ( ) Non-Antialiased
  (O) ClearType    ( ) Default
Window > Colours
 [X] Allow terminal to specify ANSI colours
 [X] Allow terminal to use xterm 256-colour mode
 Indicate bolded text by changing:
  ( ) The font  (O) The colour   ( ) Both
 [ ] Attempt to use logical palettes
 [ ] Use system colours
```

### Xfce Terminal color schemes

Copy the `colorschemes` folder to `~/.local/share/xfce4/terminal/` and restart Terminal.

### FreeBSD vt color schemes

Append your favourite theme from `freebsd_vt/` to `/boot/loader.conf`
or `/boot/loader.conf.local` and reboot.

### MobaXterm color schemes

Copy the theme content from `mobaxterm/` and paste the content to your `MobaXterm.ini` in the corresponding place (`[Colors]`).

### LXTerminal color schemes

Copy the theme content from `lxterminal/` and paste the content to your `lxterminal` in the corresponding place (`[general]`).

### Visual Studio Code color schemes

Copy the theme content from `vscode/` and paste the content to your [UserSettings.json](https://code.visualstudio.com/docs/getstarted/settings).

### Windows Terminal color schemes

Copy the theme content from `windowsterminal/` and paste the content to your `profiles.json` in the corresponding place (`"schemes"`). Then specify the name of your theme by `"colorScheme"` in `"profiles"`.

### Alacritty color schemes

Copy the theme content from `alacritty/` and paste the content to your alacritty config file, at `~/.config/alacritty/alacritty.toml`. You can also set your theme by adding the following line at your config's 1st line `import = ["~/.config/alacritty/themes/mytheme.toml"]`.

If you still need a color scheme with .yml, you can get it [here](https://github.com/mbadolato/iTerm2-Color-Schemes/tree/56d74c3e29040e44ff7e379a84e0fa3a57b3e903/alacritty).

### Ghostty color schemes

Copy theme files from `ghostty/` into `~/.config/ghostty/themes/` (or paste the content into your Ghostty config). Set `theme = <file name>` in `~/.config/ghostty/config`.

If Ghostty reports a theme not found after an upgrade, run `ghostty +list-themes` — Ghostty’s **bundled** theme names can change between releases (for example Ghostty 1.2.0). Themes from this repository keep stable file names under `ghostty/`.

[Witty](https://github.com/witty-terminal/witty) also uses Ghostty-format theme files from `ghostty/` directly: copy them into `~/.config/witty/themes/` and set `theme = <file name>` in `~/.config/witty/config` (or `config.witty`).

### Otty color schemes

Copy `.ottytheme` files from `otty/` into `~/.config/otty/themes/` (Windows: `%APPDATA%\otty\themes\`), then pick the theme in Settings → Appearance → Themes, or set `theme = <slug>` in Otty’s config.

You can also import a file via Settings → Appearance → Import Theme → Otty, double-click an `.ottytheme` in Finder, or:

```sh
otty import ./otty/0x96f.ottytheme --activate
```

Otty can also import iTerm2, Kitty, Alacritty, and Ghostty theme files from this repository if you prefer those formats. See [Otty theme docs](https://docs.otty.sh/customization/themes).

### Rio color schemes

Copy the theme file from `rio/` and paste to your rio theme config directory (typically `~/.config/rio/themes/`).
Then specify the name of your theme in the `theme` field in the [config file](https://raphamorim.io/rio/docs/#configuration-file).

### Termux color schemes

Copy the theme content from `termux/` and paste the content to `~/.termux` directory as `~/.termux/colors.properties` file and run `termux-reload-settings` to apply the theme.

### Vim color schemes

Copy the theme content from `vim/` and paste the content to `~/.vim/colors/` directory. In Vim, use `:colorscheme <scheme_name>` to apply the colorscheme.

### Ptyxis color schemes

Copy the theme file(s) you want from `ptyxis/` and paste into `~/.local/share/org.gnome.Ptyxis/palettes`, then restart Ptyxis. The new theme(s) should now be available in the global palette list in `Preferences > Appearance > Palette (may need to select 'Show All Palettes')` and `Preferences > Profiles > <profile_name> > Color > Palette`.

### Generic color schemes

These schemes work with any terminal emulator with support for the OSC 4 escape code (including the Linux console, GNOME Terminal, and more).

Copy the shell script from `generic/` and paste the script to `~/bin/set-colors.sh`, or wherever you prefer to put shell scripts.
Then add `bash ~/bin/set-colors.sh` to your shell's config file (`~/.bashrc`, `~/.zshrc`, etc).

For GNOME’s modern terminal (Ptyxis), prefer the dedicated `ptyxis/` palettes instead of OSC scripts.

### Machine-readable schemes (JSONL)

Committed machine-readable sources:

- `yaml/*.yml` — one YAML file per scheme (best for importers / Nix without XML)
- `windowsterminal/*.json` — Windows Terminal JSON objects

`tools/gen.py` also writes a local `schemes.jsonl` (gitignored): one JSON object per line with the full color map used by screenshot tooling. Run `python tools/gen.py` to regenerate it.

### Previewing color schemes

[preview_theme.py](tools/preview_theme.py) renders a full visual preview in the
terminal using inline truecolor escape codes. It does **not** modify your
terminal palette — safe to run in any truecolor-capable terminal (iTerm2, Kitty,
WezTerm, Ghostty, Cursor, etc.).

```sh
# Preview by scheme name
python3 tools/preview_theme.py -s "Your Theme Name"

# Preview from source files
python3 tools/preview_theme.py schemes/Molokai.itermcolors
python3 tools/preview_theme.py yaml/Clear Dark.yml

# Browse multiple themes: ← → navigate, q quit
python3 tools/preview_theme.py -s "Molokai" "Dracula"
```

The preview shows the ANSI palette, surface colors (foreground, background,
selection, cursor), and semantic samples (errors, git status, directory listing).

#### Live palette preview (mutates terminal colors)

[preview-generic.sh](tools/preview-generic.sh) applies OSC 4 palette changes by
sourcing shell scripts from `generic/`. Use this only when you want the current
session recolored.

```sh
bash generic/Molokai.sh
./tools/preview-generic.sh generic/Molokai.sh generic/Dracula.sh
```

[preview.rb](tools/preview.rb) is deprecated (broken on current `.itermcolors`
files). Prefer `preview_theme.py`.

---

iTerm Color Schemes | iTerm2 Color Schemes | iTerm 2 Color Schemes | iTerm Themes | iTerm2 Themes | iTerm 2 Themes

[![Analytics](https://ga-beacon.appspot.com/UA-30661340-2/mbadolato/iTerm2-Color-Schemes?pixel)](https://github.com/igrigorik/ga-beacon)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
