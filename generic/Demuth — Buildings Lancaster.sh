#!/bin/sh
# Demuth — Buildings Lancaster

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
put_template 0  "2d/23/2a"
put_template 1  "b7/01/20"
put_template 2  "5e/54/18"
put_template 3  "75/57/04"
put_template 4  "00/45/9b"
put_template 5  "71/1b/2b"
put_template 6  "04/62/8b"
put_template 7  "6a/a0/b9"
put_template 8  "4f/5d/6c"
put_template 9  "99/01/1a"
put_template 10 "50/46/00"
put_template 11 "61/48/04"
put_template 12 "00/39/83"
put_template 13 "69/00/1f"
put_template 14 "02/51/74"
put_template 15 "93/ce/e9"

color_foreground="0e/2f/86"
color_background="a0/df/fb"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "0e2f86"
  put_template_custom Ph "a0dffb"
  put_template_custom Pi "07205f"
  put_template_custom Pj "f8dd7d"
  put_template_custom Pk "0e2f86"
  put_template_custom Pl "c73a33"
  put_template_custom Pm "a0dffb"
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
