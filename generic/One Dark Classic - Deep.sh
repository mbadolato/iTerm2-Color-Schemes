#!/bin/sh
# One Dark Classic - Deep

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
put_template 0  "0c/0e/15"
put_template 1  "f6/58/66"
put_template 2  "8b/cd/5b"
put_template 3  "ef/bd/5d"
put_template 4  "41/a7/fc"
put_template 5  "c7/5a/e8"
put_template 6  "34/bf/d0"
put_template 7  "93/a4/c3"
put_template 8  "45/55/74"
put_template 9  "f6/58/66"
put_template 10 "8b/cd/5b"
put_template 11 "ef/bd/5d"
put_template 12 "41/a7/fc"
put_template 13 "c7/5a/e8"
put_template 14 "34/bf/d0"
put_template 15 "93/a4/c3"

color_foreground="93/a4/c3"
color_background="1a/21/2e"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "93a4c3"
  put_template_custom Ph "1a212e"
  put_template_custom Pi "93a4c3"
  put_template_custom Pj "2a324a"
  put_template_custom Pk "93a4c3"
  put_template_custom Pl "93a4c3"
  put_template_custom Pm "1a212e"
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
