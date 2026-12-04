#!/bin/sh
# Oxocarbon Grey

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
put_template 0  "33/35/3b"
put_template 1  "ee/53/96"
put_template 2  "42/be/65"
put_template 3  "be/95/ff"
put_template 4  "78/a9/ff"
put_template 5  "ff/7e/b6"
put_template 6  "08/bd/ba"
put_template 7  "ae/b4/be"
put_template 8  "6e/74/7d"
put_template 9  "ee/53/96"
put_template 10 "42/be/65"
put_template 11 "be/95/ff"
put_template 12 "71/89/b3"
put_template 13 "ff/7e/b6"
put_template 14 "3d/db/d9"
put_template 15 "dd/e1/e6"

color_foreground="dd/e1/e6"
color_background="1b/1c/1f"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dde1e6"
  put_template_custom Ph "1b1c1f"
  put_template_custom Pi "dde1e6"
  put_template_custom Pj "2e384c"
  put_template_custom Pk "ffffff"
  put_template_custom Pl "dde1e6"
  put_template_custom Pm "1b1c1f"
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
