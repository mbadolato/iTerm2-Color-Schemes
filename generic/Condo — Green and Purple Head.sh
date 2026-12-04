#!/bin/sh
# Condo — Green and Purple Head

# source for these helper functions:
# https://github.com/chriskempson/base16-shell/blob/master/templates/default.mustache
if [ -n "$TMUX" ]; then
  # Tell tmux to pass the escape sequences through
  # (Source: http://permalink.gmane.org/gmane.comp.terminal-emulators.tmux.user/1324)
  put_template() { printf '\033Ptmux;\033\033]4;%d;rgb:%s\033\033\\\033\\' $@; }
  put_template_var() { printf '\033Ptmux;\033\033]%d;rgb:%s\033\033\\\033\\' $@; }
  put_template_custom() { printf '\033Ptmux;\033\033]%s%s\033\033\\\033\\' $@; }
elif [ "${TERM%%[-.]*}" = "screen" ]; then
  # GNU screen (screen, screen-256color, screen-256color-bce)
  put_template() { printf '\033P\033]4;%d;rgb:%s\007\033\\' $@; }
  put_template_var() { printf '\033P\033]%d;rgb:%s\007\033\\' $@; }
  put_template_custom() { printf '\033P\033]%s%s\007\033\\' $@; }
elif [ "${TERM%%-*}" = "linux" ]; then
  put_template() { [ $1 -lt 16 ] && printf "\e]P%x%s" $1 $(echo $2 | sed 's/\///g'); }
  put_template_var() { true; }
  put_template_custom() { true; }
else
  put_template() { printf '\033]4;%d;rgb:%s\033\\' $@; }
  put_template_var() { printf '\033]%d;rgb:%s\033\\' $@; }
  put_template_custom() { printf '\033]%s%s\033\\' $@; }
fi

# 16 color space
put_template 0  "44/27/61"
put_template 1  "f8/74/53"
put_template 2  "67/b9/48"
put_template 3  "bf/9e/3d"
put_template 4  "94/9a/e5"
put_template 5  "bc/87/e2"
put_template 6  "49/b9/8f"
put_template 7  "ea/e3/db"
put_template 8  "72/64/9e"
put_template 9  "ff/ae/89"
put_template 10 "a1/d8/62"
put_template 11 "de/c2/74"
put_template 12 "b3/c0/ff"
put_template 13 "e7/aa/f5"
put_template 14 "6d/dc/c0"
put_template 15 "f9/f4/ee"

color_foreground="ea/e3/db"
color_background="27/0c/3e"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "eae3db"
  put_template_custom Ph "270c3e"
  put_template_custom Pi "f9f4ee"
  put_template_custom Pj "4b2a6a"
  put_template_custom Pk "eae3db"
  put_template_custom Pl "6abd4b"
  put_template_custom Pm "270c3e"
else
  put_template_var 10 $color_foreground
  put_template_var 11 $color_background
  if [ "${TERM%%-*}" = "rxvt" ]; then
    put_template_var 708 $color_background # internal border (rxvt)
  fi
  put_template_custom 12 ";7" # cursor (reverse video)
fi

# clean up
unset -f put_template
unset -f put_template_var
unset -f put_template_custom

unset color_foreground
unset color_background
