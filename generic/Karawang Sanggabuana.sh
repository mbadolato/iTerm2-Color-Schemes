#!/bin/sh
# Karawang Sanggabuana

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
put_template 0  "10/17/14"
put_template 1  "e8/7a/64"
put_template 2  "34/d3/99"
put_template 3  "e5/b5/67"
put_template 4  "56/cc/f2"
put_template 5  "b4/9b/f5"
put_template 6  "2d/d4/bf"
put_template 7  "c8/d6/ce"
put_template 8  "55/6c/60"
put_template 9  "f5/98/85"
put_template 10 "6e/e7/b7"
put_template 11 "f2/ca/85"
put_template 12 "7d/d8/f6"
put_template 13 "cb/b9/f8"
put_template 14 "5e/ea/d4"
put_template 15 "e4/ec/e7"

color_foreground="e4/ec/e7"
color_background="09/0e/0c"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e4ece7"
  put_template_custom Ph "090e0c"
  put_template_custom Pi "e4ece7"
  put_template_custom Pj "1f2e27"
  put_template_custom Pk "e4ece7"
  put_template_custom Pl "34d399"
  put_template_custom Pm "05140e"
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
