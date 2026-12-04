#!/bin/sh
# Demuth — Provincetown Dunes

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
put_template 0  "3d/1a/52"
put_template 1  "cb/13/25"
put_template 2  "6c/63/32"
put_template 3  "91/5d/01"
put_template 4  "1d/4f/d3"
put_template 5  "aa/37/91"
put_template 6  "70/57/bb"
put_template 7  "c0/a6/a9"
put_template 8  "74/62/78"
put_template 9  "b0/04/1c"
put_template 10 "5f/54/02"
put_template 11 "7b/4e/01"
put_template 12 "00/32/df"
put_template 13 "a1/01/86"
put_template 14 "66/3a/c1"
put_template 15 "ec/d4/d7"

color_foreground="3d/1a/52"
color_background="fd/e4/e7"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "3d1a52"
  put_template_custom Ph "fde4e7"
  put_template_custom Pi "2b0f3d"
  put_template_custom Pj "efc2da"
  put_template_custom Pk "3d1a52"
  put_template_custom Pl "d33c36"
  put_template_custom Pm "fde4e7"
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
