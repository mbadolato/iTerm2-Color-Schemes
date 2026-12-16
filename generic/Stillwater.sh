#!/bin/sh
# Stillwater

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
put_template 0  "a6/ad/ae"
put_template 1  "e3/a1/95"
put_template 2  "ba/d0/a6"
put_template 3  "e5/cb/94"
put_template 4  "a9/c9/e6"
put_template 5  "d2/b4/de"
put_template 6  "9b/d4/cc"
put_template 7  "c5/c9/c0"
put_template 8  "bb/c1/c1"
put_template 9  "ea/b8/ae"
put_template 10 "cb/db/bb"
put_template 11 "eb/d7/ae"
put_template 12 "be/d6/ec"
put_template 13 "dd/c6/e6"
put_template 14 "b3/de/d8"
put_template 15 "d3/d6/cf"

color_foreground="de/dc/d3"
color_background="1a/41/48"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "1a4148"
  put_template_custom Pi "d3d6cf"
  put_template_custom Pj "416064"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "e5cb94"
  put_template_custom Pm "1a4148"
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
