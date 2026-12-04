#!/bin/sh
# Riley — Fall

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
put_template 0  "31/31/2c"
put_template 1  "96/96/8f"
put_template 2  "ae/ae/a7"
put_template 3  "d1/d2/c9"
put_template 4  "89/8a/83"
put_template 5  "a2/a2/9b"
put_template 6  "be/be/b6"
put_template 7  "e8/e9/e0"
put_template 8  "63/64/5e"
put_template 9  "bb/bb/b3"
put_template 10 "d5/d5/cd"
put_template 11 "ef/ef/e6"
put_template 12 "ae/ae/a7"
put_template 13 "c8/c8/c0"
put_template 14 "e2/e2/d9"
put_template 15 "fc/fd/f3"

color_foreground="e8/e9/e0"
color_background="16/16/13"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e8e9e0"
  put_template_custom Ph "161613"
  put_template_custom Pi "fcfdf3"
  put_template_custom Pj "383834"
  put_template_custom Pk "e8e9e0"
  put_template_custom Pl "e8e9e0"
  put_template_custom Pm "161613"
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
