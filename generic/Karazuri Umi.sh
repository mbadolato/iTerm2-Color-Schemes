#!/bin/sh
# Karazuri Umi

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
put_template 0  "14/14/1b"
put_template 1  "e8/70/7e"
put_template 2  "a3/c9/7a"
put_template 3  "d6/b7/7a"
put_template 4  "82/a8/e8"
put_template 5  "c4/a8/f5"
put_template 6  "7f/c4/b4"
put_template 7  "c8/c0/93"
put_template 8  "ab/aa/a4"
put_template 9  "f2/61/6e"
put_template 10 "8f/b5/73"
put_template 11 "e8/c8/8a"
put_template 12 "6f/b5/d6"
put_template 13 "b8/b4/d0"
put_template 14 "9e/d6/d8"
put_template 15 "e2/dc/c5"

color_foreground="e2/dc/c5"
color_background="1a/1a/22"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e2dcc5"
  put_template_custom Ph "1a1a22"
  put_template_custom Pi "e2dcc5"
  put_template_custom Pj "2d3f5c"
  put_template_custom Pk "e2dcc5"
  put_template_custom Pl "e2dcc5"
  put_template_custom Pm "1a1a22"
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
