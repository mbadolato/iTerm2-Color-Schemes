#!/bin/sh
# Condo — Dancing to Miles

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
put_template 0  "46/22/20"
put_template 1  "e3/7e/6a"
put_template 2  "a3/a1/7d"
put_template 3  "c5/94/55"
put_template 4  "9a/9a/c3"
put_template 5  "bf/8d/a8"
put_template 6  "82/a7/a6"
put_template 7  "e5/dd/d1"
put_template 8  "7a/5b/50"
put_template 9  "ff/ad/93"
put_template 10 "c8/c6/a7"
put_template 11 "e7/bc/87"
put_template 12 "c0/c0/e5"
put_template 13 "e1/b5/cd"
put_template 14 "ac/cb/cb"
put_template 15 "f7/f1/e8"

color_foreground="e5/dd/d1"
color_background="24/0a/0c"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e5ddd1"
  put_template_custom Ph "240a0c"
  put_template_custom Pi "f7f1e8"
  put_template_custom Pj "4b2722"
  put_template_custom Pk "e5ddd1"
  put_template_custom Pl "e4896a"
  put_template_custom Pm "240a0c"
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
