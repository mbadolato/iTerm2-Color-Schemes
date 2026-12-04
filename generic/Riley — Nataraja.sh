#!/bin/sh
# Riley — Nataraja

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
put_template 0  "16/3b/2c"
put_template 1  "ea/6b/5e"
put_template 2  "72/ab/42"
put_template 3  "c7/8b/09"
put_template 4  "8a/8f/e1"
put_template 5  "cd/76/b0"
put_template 6  "59/9f/d8"
put_template 7  "ef/e4/c7"
put_template 8  "47/6d/5c"
put_template 9  "ff/a4/7a"
put_template 10 "bb/c9/49"
put_template 11 "e1/b7/5c"
put_template 12 "b1/b7/fd"
put_template 13 "ee/a1/d3"
put_template 14 "9b/c1/f1"
put_template 15 "fd/f5/df"

color_foreground="ef/e4/c7"
color_background="04/16/0e"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "efe4c7"
  put_template_custom Ph "04160e"
  put_template_custom Pi "fdf5df"
  put_template_custom Pj "2f3058"
  put_template_custom Pk "efe4c7"
  put_template_custom Pl "d49824"
  put_template_custom Pm "04160e"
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
