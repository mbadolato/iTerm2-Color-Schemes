#!/bin/sh
# Shirley's Shop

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
put_template 0  "23/1b/14"
put_template 1  "5f/24/32"
put_template 2  "1e/3e/2a"
put_template 3  "50/31/0d"
put_template 4  "1e/37/65"
put_template 5  "51/25/5d"
put_template 6  "05/3e/44"
put_template 7  "48/30/23"
put_template 8  "1a/14/0f"
put_template 9  "45/1a/25"
put_template 10 "16/2d/1f"
put_template 11 "3a/24/09"
put_template 12 "16/28/4a"
put_template 13 "3b/1b/44"
put_template 14 "04/2d/32"
put_template 15 "35/23/1a"

color_foreground="23/2b/24"
color_background="c9/9a/6c"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "232b24"
  put_template_custom Ph "c99a6c"
  put_template_custom Pi "35231a"
  put_template_custom Pj "1e3e2a"
  put_template_custom Pk "fefeff"
  put_template_custom Pl "50310d"
  put_template_custom Pm "c99a6c"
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
