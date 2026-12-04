#!/bin/sh
# Karazuri Kami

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
put_template 0  "29/28/30"
put_template 1  "89/2d/38"
put_template 2  "36/56/1d"
put_template 3  "60/4e/22"
put_template 4  "2b/49/7a"
put_template 5  "52/3b/83"
put_template 6  "22/56/4d"
put_template 7  "ca/c3/b1"
put_template 8  "4b/49/43"
put_template 9  "98/1f/2e"
put_template 10 "34/61/1e"
put_template 11 "67/4b/0f"
put_template 12 "20/54/7a"
put_template 13 "51/49/67"
put_template 14 "23/53/67"
put_template 15 "c8/c2/b0"

color_foreground="29/28/30"
color_background="d2/cc/bc"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "292830"
  put_template_custom Ph "d2ccbc"
  put_template_custom Pi "292830"
  put_template_custom Pj "b2bac8"
  put_template_custom Pk "292830"
  put_template_custom Pl "292830"
  put_template_custom Pm "d2ccbc"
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
