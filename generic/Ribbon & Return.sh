#!/bin/sh
# Ribbon & Return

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
put_template 0  "ba/bf/c0"
put_template 1  "ee/ae/b0"
put_template 2  "a8/ce/a6"
put_template 3  "ea/c1/7f"
put_template 4  "a0/c2/e3"
put_template 5  "d9/b2/d6"
put_template 6  "9c/d4/cb"
put_template 7  "c5/c9/c0"
put_template 8  "cb/ce/cf"
put_template 9  "f2/c1/c3"
put_template 10 "bd/da/bb"
put_template 11 "ef/d0/9e"
put_template 12 "b7/d1/ea"
put_template 13 "e2/c4/e0"
put_template 14 "b4/de/d7"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="8b/26/35"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "8b2635"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "9c4a55"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "eac17f"
  put_template_custom Pm "8b2635"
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
