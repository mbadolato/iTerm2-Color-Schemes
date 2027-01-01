#!/bin/sh
# Flynt Light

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
put_template 0  "ef/ea/d9"
put_template 1  "a7/28/1b"
put_template 2  "63/69/12"
put_template 3  "8b/5f/05"
put_template 4  "23/64/89"
put_template 5  "80/3f/75"
put_template 6  "05/6c/65"
put_template 7  "3d/32/28"
put_template 8  "be/b7/a7"
put_template 9  "86/16/0b"
put_template 10 "4c/52/03"
put_template 11 "6c/49/03"
put_template 12 "13/4e/6e"
put_template 13 "66/2d/5d"
put_template 14 "00/54/4e"
put_template 15 "1a/15/12"

color_foreground="3d/32/28"
color_background="fa/f6/e9"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "3d3228"
  put_template_custom Ph "faf6e9"
  put_template_custom Pi "1a1512"
  put_template_custom Pj "d2ccbc"
  put_template_custom Pk "1a1512"
  put_template_custom Pl "8b5f05"
  put_template_custom Pm "faf6e9"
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
