#!/bin/sh
# Snipe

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
put_template 0  "12/1c/2c"
put_template 1  "e4/9d/a0"
put_template 2  "aa/c7/97"
put_template 3  "e7/c4/75"
put_template 4  "9e/be/eb"
put_template 5  "c7/ae/db"
put_template 6  "8b/cb/d0"
put_template 7  "d0/d8/d8"
put_template 8  "8e/93/9b"
put_template 9  "eb/b7/ba"
put_template 10 "c1/d6/b3"
put_template 11 "ed/d4/9a"
put_template 12 "b8/d0/f0"
put_template 13 "d6/c4/e5"
put_template 14 "aa/d9/dd"
put_template 15 "dd/e3/e3"

color_foreground="ef/ea/dd"
color_background="1c/29/45"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "efeadd"
  put_template_custom Ph "1c2945"
  put_template_custom Pi "dde3e3"
  put_template_custom Pj "465063"
  put_template_custom Pk "efeadd"
  put_template_custom Pl "e7c475"
  put_template_custom Pm "1c2945"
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
