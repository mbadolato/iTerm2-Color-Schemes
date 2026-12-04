#!/bin/sh
# Tanaka — Red and Black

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
put_template 0  "10/1a/2d"
put_template 1  "ab/0b/01"
put_template 2  "51/6b/56"
put_template 3  "89/60/27"
put_template 4  "38/60/ac"
put_template 5  "92/49/58"
put_template 6  "4a/68/75"
put_template 7  "bb/aa/97"
put_template 8  "68/72/84"
put_template 9  "db/45/01"
put_template 10 "70/87/74"
put_template 11 "d0/a2/60"
put_template 12 "55/81/c1"
put_template 13 "b2/66/78"
put_template 14 "67/86/92"
put_template 15 "fe/f9/f4"

color_foreground="23/17/14"
color_background="f8/ec/de"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "231714"
  put_template_custom Ph "f8ecde"
  put_template_custom Pi "150a08"
  put_template_custom Pj "f4cdc6"
  put_template_custom Pk "231714"
  put_template_custom Pl "da3301"
  put_template_custom Pm "f8ecde"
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
