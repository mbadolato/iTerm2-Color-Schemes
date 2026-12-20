#!/bin/sh
# Knafeh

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
put_template 0  "95/8d/80"
put_template 1  "ff/a9/92"
put_template 2  "bb/dc/99"
put_template 3  "ff/d2/7c"
put_template 4  "ad/be/ff"
put_template 5  "cc/b6/d6"
put_template 6  "8b/df/f0"
put_template 7  "ef/e7/d5"
put_template 8  "c7/c0/b1"
put_template 9  "ff/bf/a8"
put_template 10 "d1/f2/af"
put_template 11 "ff/e8/92"
put_template 12 "c3/d4/ff"
put_template 13 "e2/cc/ec"
put_template 14 "a1/f5/ff"
put_template 15 "ff/fd/eb"

color_foreground="ef/e7/d5"
color_background="26/25/23"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "efe7d5"
  put_template_custom Ph "262523"
  put_template_custom Pi "efe7d5"
  put_template_custom Pj "5c4a31"
  put_template_custom Pk "efe7d5"
  put_template_custom Pl "ffd27c"
  put_template_custom Pm "262523"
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
