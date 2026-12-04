#!/bin/sh
# Daylight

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
put_template 0  "af/a5/9e"
put_template 1  "61/61/61"
put_template 2  "99/35/a2"
put_template 3  "40/60/a3"
put_template 4  "7e/5c/05"
put_template 5  "54/69/03"
put_template 6  "c5/03/1f"
put_template 7  "2b/21/19"
put_template 8  "b5/ab/a3"
put_template 9  "03/4d/4d"
put_template 10 "79/0d/83"
put_template 11 "25/42/83"
put_template 12 "5a/41/00"
put_template 13 "3b/4b/01"
put_template 14 "8f/01/13"
put_template 15 "61/61/61"

color_foreground="14/14/14"
color_background="f5/eb/e3"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "141414"
  put_template_custom Ph "f5ebe3"
  put_template_custom Pi "141414"
  put_template_custom Pj "141414"
  put_template_custom Pk "f5ebe3"
  put_template_custom Pl "141414"
  put_template_custom Pm "f5ebe3"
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
