#!/bin/sh
# Pelton — Orbits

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
put_template 0  "12/22/37"
put_template 1  "e6/5d/76"
put_template 2  "4f/b7/72"
put_template 3  "e4/a4/29"
put_template 4  "51/7d/f4"
put_template 5  "ac/7c/ec"
put_template 6  "33/c6/d9"
put_template 7  "d1/ce/e4"
put_template 8  "6f/6b/85"
put_template 9  "fa/91/9a"
put_template 10 "82/d7/9a"
put_template 11 "ee/e1/80"
put_template 12 "8b/ac/fa"
put_template 13 "cc/a7/fa"
put_template 14 "85/e2/ed"
put_template 15 "f5/f2/e2"

color_foreground="d3/d2/e6"
color_background="02/0c/18"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d3d2e6"
  put_template_custom Ph "020c18"
  put_template_custom Pi "f1ecd2"
  put_template_custom Pj "172b4b"
  put_template_custom Pk "d3d2e6"
  put_template_custom Pl "eee180"
  put_template_custom Pm "020c18"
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
