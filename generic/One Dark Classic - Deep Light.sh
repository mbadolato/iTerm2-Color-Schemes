#!/bin/sh
# One Dark Classic - Deep Light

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
put_template 0  "c9/cf/db"
put_template 1  "ea/2f/28"
put_template 2  "2c/9c/30"
put_template 3  "97/5b/00"
put_template 4  "24/67/ff"
put_template 5  "a8/00/a7"
put_template 6  "00/7b/c1"
put_template 7  "75/7d/8e"
put_template 8  "93/9c/ad"
put_template 9  "ea/2f/28"
put_template 10 "2c/9c/30"
put_template 11 "97/5b/00"
put_template 12 "24/67/ff"
put_template 13 "a8/00/a7"
put_template 14 "00/7b/c1"
put_template 15 "29/35/4d"

color_foreground="29/35/4d"
color_background="e7/ed/f9"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "29354d"
  put_template_custom Ph "e7edf9"
  put_template_custom Pi "29354d"
  put_template_custom Pj "c9cfdb"
  put_template_custom Pk "29354d"
  put_template_custom Pl "29354d"
  put_template_custom Pm "e7edf9"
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
