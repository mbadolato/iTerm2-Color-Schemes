#!/bin/sh
# One Dark Classic - Warm Light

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
put_template 0  "e2/dc/cf"
put_template 1  "db/60/52"
put_template 2  "59/9f/58"
put_template 3  "94/6a/21"
put_template 4  "49/7b/e5"
put_template 5  "a0/35/9d"
put_template 6  "28/83/b4"
put_template 7  "86/82/7f"
put_template 8  "a5/a0/9d"
put_template 9  "db/60/52"
put_template 10 "59/9f/58"
put_template 11 "94/6a/21"
put_template 12 "49/7b/e5"
put_template 13 "a0/35/9d"
put_template 14 "28/83/b4"
put_template 15 "3f/39/34"

color_foreground="3f/39/34"
color_background="ff/fa/ed"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "3f3934"
  put_template_custom Ph "fffaed"
  put_template_custom Pi "3f3934"
  put_template_custom Pj "e2dccf"
  put_template_custom Pk "3f3934"
  put_template_custom Pl "3f3934"
  put_template_custom Pm "fffaed"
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
