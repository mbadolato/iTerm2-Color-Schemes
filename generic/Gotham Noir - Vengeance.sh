#!/bin/sh
# Gotham Noir - Vengeance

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
put_template 0  "15/14/17"
put_template 1  "ef/6c/74"
put_template 2  "6e/c7/98"
put_template 3  "e8/be/54"
put_template 4  "7b/ae/e6"
put_template 5  "be/9a/e6"
put_template 6  "6f/c2/ca"
put_template 7  "dd/d8/d5"
put_template 8  "91/89/94"
put_template 9  "f6/8e/94"
put_template 10 "87/d7/ad"
put_template 11 "f2/ce/74"
put_template 12 "9a/c2/ee"
put_template 13 "cf/b2/ee"
put_template 14 "8a/d2/d9"
put_template 15 "f0/ec/ea"

color_foreground="dd/d8/d5"
color_background="15/14/17"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "ddd8d5"
  put_template_custom Ph "151417"
  put_template_custom Pi "f0ecea"
  put_template_custom Pj "3a2c33"
  put_template_custom Pk "f0ecea"
  put_template_custom Pl "e5535c"
  put_template_custom Pm "f8f4f5"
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
