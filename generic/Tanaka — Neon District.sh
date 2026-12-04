#!/bin/sh
# Tanaka — Neon District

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
put_template 0  "1a/1a/1e"
put_template 1  "ef/02/1b"
put_template 2  "00/a2/2b"
put_template 3  "eb/a0/02"
put_template 4  "00/39/fe"
put_template 5  "d1/01/cb"
put_template 6  "00/a1/cb"
put_template 7  "b3/b3/bb"
put_template 8  "50/50/58"
put_template 9  "ff/52/00"
put_template 10 "00/d9/00"
put_template 11 "be/bf/00"
put_template 12 "0c/82/ff"
put_template 13 "fd/03/ff"
put_template 14 "00/cb/cc"
put_template 15 "e0/e0/e8"

color_foreground="1a/1a/1e"
color_background="f5/f5/f5"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "1a1a1e"
  put_template_custom Ph "f5f5f5"
  put_template_custom Pi "0e0e10"
  put_template_custom Pj "e0d8f0"
  put_template_custom Pk "1a1a1e"
  put_template_custom Pl "ff0098"
  put_template_custom Pm "f5f5f5"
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
