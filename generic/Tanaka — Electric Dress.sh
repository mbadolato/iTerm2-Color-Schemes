#!/bin/sh
# Tanaka — Electric Dress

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
put_template 0  "05/06/08"
put_template 1  "ff/2e/30"
put_template 2  "36/b9/2b"
put_template 3  "fc/a6/01"
put_template 4  "44/75/f6"
put_template 5  "fb/3a/7f"
put_template 6  "03/c3/c3"
put_template 7  "cd/ca/c3"
put_template 8  "73/74/7c"
put_template 9  "fe/78/02"
put_template 10 "6d/e8/50"
put_template 11 "fd/f7/08"
put_template 12 "6d/9f/fe"
put_template 13 "a6/70/f3"
put_template 14 "60/ea/e2"
put_template 15 "f7/f5/ec"

color_foreground="ee/eb/df"
color_background="0e/0f/14"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "eeebdf"
  put_template_custom Ph "0e0f14"
  put_template_custom Pi "fcfaf1"
  put_template_custom Pj "522217"
  put_template_custom Pk "eeebdf"
  put_template_custom Pl "fb4b19"
  put_template_custom Pm "0e0f14"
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
