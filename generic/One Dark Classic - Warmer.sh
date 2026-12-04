#!/bin/sh
# One Dark Classic - Warmer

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
put_template 0  "10/10/12"
put_template 1  "de/5d/68"
put_template 2  "8f/b5/73"
put_template 3  "db/b6/71"
put_template 4  "57/a5/e5"
put_template 5  "bb/70/d2"
put_template 6  "51/a8/b3"
put_template 7  "a7/aa/b0"
put_template 8  "5a/5b/5e"
put_template 9  "de/5d/68"
put_template 10 "8f/b5/73"
put_template 11 "db/b6/71"
put_template 12 "57/a5/e5"
put_template 13 "bb/70/d2"
put_template 14 "51/a8/b3"
put_template 15 "a7/aa/b0"

color_foreground="a7/aa/b0"
color_background="23/23/26"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "a7aab0"
  put_template_custom Ph "232326"
  put_template_custom Pi "a7aab0"
  put_template_custom Pj "37383d"
  put_template_custom Pk "a7aab0"
  put_template_custom Pl "a7aab0"
  put_template_custom Pm "232326"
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
