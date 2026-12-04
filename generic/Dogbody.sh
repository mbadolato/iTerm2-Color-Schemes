#!/bin/sh
# Dogbody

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
put_template 0  "10/1b/15"
put_template 1  "d5/8b/7c"
put_template 2  "9c/b5/8c"
put_template 3  "db/b5/73"
put_template 4  "8c/a7/b0"
put_template 5  "b0/9a/ab"
put_template 6  "8c/b6/a2"
put_template 7  "c8/c5/ad"
put_template 8  "86/8c/88"
put_template 9  "e0/aa/9f"
put_template 10 "b7/c9/ab"
put_template 11 "e5/c9/99"
put_template 12 "ab/bf/c5"
put_template 13 "c5/b5/c2"
put_template 14 "ab/ca/bb"
put_template 15 "d7/d5/c3"

color_foreground="ef/ea/dd"
color_background="13/25/1c"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "efeadd"
  put_template_custom Ph "13251c"
  put_template_custom Pi "d7d5c3"
  put_template_custom Pj "3f4c43"
  put_template_custom Pk "efeadd"
  put_template_custom Pl "dbb573"
  put_template_custom Pm "13251c"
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
