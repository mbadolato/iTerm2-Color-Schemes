#!/bin/sh
# Red Pill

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
put_template 0  "b1/b8/b8"
put_template 1  "f4/b0/a3"
put_template 2  "bf/d6/a4"
put_template 3  "f2/d0/8e"
put_template 4  "af/d0/e8"
put_template 5  "dd/ba/de"
put_template 6  "a3/dd/d1"
put_template 7  "c5/c9/c0"
put_template 8  "c4/c9/c9"
put_template 9  "f7/c3/b9"
put_template 10 "ce/e0/ba"
put_template 11 "f5/db/a9"
put_template 12 "c2/db/ee"
put_template 13 "e5/cb/e6"
put_template 14 "b9/e5/dc"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="85/1f/2b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "851f2b"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "97454d"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "bfd6a4"
  put_template_custom Pm "851f2b"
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
