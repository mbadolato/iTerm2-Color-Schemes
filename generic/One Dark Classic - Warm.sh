#!/bin/sh
# One Dark Classic - Warm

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
put_template 0  "19/1a/1c"
put_template 1  "e1/6d/77"
put_template 2  "99/bc/80"
put_template 3  "df/be/81"
put_template 4  "68/ae/e8"
put_template 5  "c2/7f/d7"
put_template 6  "5f/af/b9"
put_template 7  "b1/b4/b9"
put_template 8  "64/65/68"
put_template 9  "e1/6d/77"
put_template 10 "99/bc/80"
put_template 11 "df/be/81"
put_template 12 "68/ae/e8"
put_template 13 "c2/7f/d7"
put_template 14 "5f/af/b9"
put_template 15 "b1/b4/b9"

color_foreground="b1/b4/b9"
color_background="2c/2d/30"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "b1b4b9"
  put_template_custom Ph "2c2d30"
  put_template_custom Pi "b1b4b9"
  put_template_custom Pj "404247"
  put_template_custom Pk "b1b4b9"
  put_template_custom Pl "b1b4b9"
  put_template_custom Pm "2c2d30"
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
