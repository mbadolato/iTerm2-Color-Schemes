#!/bin/sh
# Monet — Lumière Dorée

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
put_template 0  "33/24/4b"
put_template 1  "a2/31/00"
put_template 2  "44/6b/00"
put_template 3  "86/4f/02"
put_template 4  "48/51/b0"
put_template 5  "88/35/8e"
put_template 6  "00/6b/74"
put_template 7  "c4/a9/68"
put_template 8  "75/6d/86"
put_template 9  "bf/42/13"
put_template 10 "58/80/21"
put_template 11 "a2/60/01"
put_template 12 "5a/66/c7"
put_template 13 "9e/4a/a4"
put_template 14 "13/80/8a"
put_template 15 "fd/fa/f1"

color_foreground="3f/2d/5b"
color_background="fb/e4/ad"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "3f2d5b"
  put_template_custom Ph "fbe4ad"
  put_template_custom Pi "2d1b47"
  put_template_custom Pj "dfbf70"
  put_template_custom Pk "3f2d5b"
  put_template_custom Pl "7c44c3"
  put_template_custom Pm "fbe4ad"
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
