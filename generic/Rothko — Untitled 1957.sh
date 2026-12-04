#!/bin/sh
# Rothko — Untitled 1957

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
put_template 0  "02/22/14"
put_template 1  "7c/97/81"
put_template 2  "3b/b9/74"
put_template 3  "a7/c8/aa"
put_template 4  "44/a0/80"
put_template 5  "76/9f/6d"
put_template 6  "87/bb/aa"
put_template 7  "b1/c3/b7"
put_template 8  "63/7f/6f"
put_template 9  "89/ae/90"
put_template 10 "00/d4/7b"
put_template 11 "b4/e0/b9"
put_template 12 "31/ba/91"
put_template 13 "80/b7/74"
put_template 14 "8d/d4/bd"
put_template 15 "e8/f1/eb"

color_foreground="ca/d8/cf"
color_background="01/2f/1c"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "cad8cf"
  put_template_custom Ph "012f1c"
  put_template_custom Pi "e8f1eb"
  put_template_custom Pj "0c5537"
  put_template_custom Pk "cad8cf"
  put_template_custom Pl "00ae64"
  put_template_custom Pm "012f1c"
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
