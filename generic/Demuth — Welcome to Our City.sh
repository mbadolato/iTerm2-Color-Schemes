#!/bin/sh
# Demuth — Welcome to Our City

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
put_template 0  "25/1f/0f"
put_template 1  "ab/29/13"
put_template 2  "65/58/1c"
put_template 3  "7f/50/01"
put_template 4  "5d/32/1e"
put_template 5  "82/2c/2b"
put_template 6  "6c/58/4e"
put_template 7  "ae/97/6a"
put_template 8  "6c/59/45"
put_template 9  "95/17/01"
put_template 10 "57/48/03"
put_template 11 "6b/42/02"
put_template 12 "5a/21/01"
put_template 13 "80/02/14"
put_template 14 "63/46/36"
put_template 15 "dd/c4/92"

color_foreground="25/1f/0f"
color_background="ee/d4/9f"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "251f0f"
  put_template_custom Ph "eed49f"
  put_template_custom Pi "171204"
  put_template_custom Pj "dbb879"
  put_template_custom Pk "251f0f"
  put_template_custom Pl "b54226"
  put_template_custom Pm "eed49f"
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
