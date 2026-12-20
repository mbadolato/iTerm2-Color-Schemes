#!/bin/sh
# NOTT Nótt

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
put_template 0  "2b/2b/2f"
put_template 1  "fd/7d/55"
put_template 2  "71/e5/ac"
put_template 3  "f6/d7/68"
put_template 4  "99/c1/fd"
put_template 5  "fd/86/a6"
put_template 6  "61/ed/ed"
put_template 7  "ec/ec/f0"
put_template 8  "82/8f/a1"
put_template 9  "fd/9c/7e"
put_template 10 "7d/f9/bc"
put_template 11 "fe/eb/a7"
put_template 12 "b6/d3/fe"
put_template 13 "fd/a5/ba"
put_template 14 "7d/fe/fe"
put_template 15 "ff/ff/ff"

color_foreground="ec/ec/f0"
color_background="15/15/17"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "ececf0"
  put_template_custom Ph "151517"
  put_template_custom Pi "ffffff"
  put_template_custom Pj "37324e"
  put_template_custom Pk "ececf0"
  put_template_custom Pl "f43f5e"
  put_template_custom Pm "151517"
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
