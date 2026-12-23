#!/bin/sh
# Pigment Ink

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
put_template 0  "3a/36/2f"
put_template 1  "da/66/53"
put_template 2  "73/91/5f"
put_template 3  "bc/8a/2c"
put_template 4  "74/88/bd"
put_template 5  "ad/7d/6a"
put_template 6  "74/8d/8e"
put_template 7  "ec/e7/da"
put_template 8  "8f/88/7c"
put_template 9  "da/66/53"
put_template 10 "73/91/5f"
put_template 11 "bc/8a/2c"
put_template 12 "74/88/bd"
put_template 13 "ad/7d/6a"
put_template 14 "74/8d/8e"
put_template 15 "ec/e7/da"

color_foreground="ec/e7/da"
color_background="23/1a/11"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "ece7da"
  put_template_custom Ph "231a11"
  put_template_custom Pi "ece7da"
  put_template_custom Pj "3a362f"
  put_template_custom Pk "ece7da"
  put_template_custom Pl "da6653"
  put_template_custom Pm "231a11"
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
