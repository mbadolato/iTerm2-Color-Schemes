#!/bin/sh
# Condo — Lost at Sea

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
put_template 0  "36/42/47"
put_template 1  "fe/82/5c"
put_template 2  "7c/bd/89"
put_template 3  "c7/a9/2a"
put_template 4  "7c/aa/ff"
put_template 5  "b9/9b/de"
put_template 6  "41/c1/ba"
put_template 7  "ea/e8/e1"
put_template 8  "68/77/7d"
put_template 9  "ff/b7/97"
put_template 10 "a3/db/ad"
put_template 11 "f5/c0/76"
put_template 12 "ab/cd/ff"
put_template 13 "df/bb/ef"
put_template 14 "82/de/d2"
put_template 15 "fa/f8/f2"

color_foreground="ea/e8/e1"
color_background="1c/27/2b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "eae8e1"
  put_template_custom Ph "1c272b"
  put_template_custom Pi "faf8f2"
  put_template_custom Pj "2b4764"
  put_template_custom Pk "eae8e1"
  put_template_custom Pl "f0764f"
  put_template_custom Pm "1c272b"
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
