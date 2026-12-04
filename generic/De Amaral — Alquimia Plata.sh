#!/bin/sh
# De Amaral — Alquimia Plata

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
put_template 0  "13/11/03"
put_template 1  "a6/7e/44"
put_template 2  "93/a9/58"
put_template 3  "d9/ba/70"
put_template 4  "74/8c/67"
put_template 5  "94/92/8a"
put_template 6  "af/b1/8d"
put_template 7  "c3/be/ab"
put_template 8  "6d/6a/53"
put_template 9  "c4/8e/3c"
put_template 10 "a3/c0/50"
put_template 11 "f6/cd/66"
put_template 12 "82/a2/71"
put_template 13 "a9/a6/9b"
put_template 14 "c4/c7/96"
put_template 15 "f1/ef/e6"

color_foreground="d8/d4/c6"
color_background="1e/1b/06"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d8d4c6"
  put_template_custom Ph "1e1b06"
  put_template_custom Pi "f1efe6"
  put_template_custom Pj "423b11"
  put_template_custom Pk "d8d4c6"
  put_template_custom Pl "b38c15"
  put_template_custom Pm "1e1b06"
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
