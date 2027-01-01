#!/bin/sh
# TerminalStyles Golden Forest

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
put_template 0  "1a/1f/0d"
put_template 1  "a8/5a/2a"
put_template 2  "7a/8f/3e"
put_template 3  "d4/a0/17"
put_template 4  "56/67/43"
put_template 5  "8b/6f/3a"
put_template 6  "a9/b8/7c"
put_template 7  "e8/d6/8a"
put_template 8  "3d/44/29"
put_template 9  "d4/82/5c"
put_template 10 "a8/bf/66"
put_template 11 "f4/c9/48"
put_template 12 "7a/8a/5e"
put_template 13 "b8/96/6a"
put_template 14 "c8/d4/a0"
put_template 15 "f5/e8/b8"

color_foreground="e8/c8/73"
color_background="0d/11/08"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e8c873"
  put_template_custom Ph "0d1108"
  put_template_custom Pi "e8c873"
  put_template_custom Pj "5a4a1a"
  put_template_custom Pk "e8c873"
  put_template_custom Pl "ffb938"
  put_template_custom Pm "0d1108"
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
