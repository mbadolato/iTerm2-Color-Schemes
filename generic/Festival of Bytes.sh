#!/bin/sh
# Festival of Bytes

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
put_template 0  "cd/d1/d2"
put_template 1  "eb/c9/c5"
put_template 2  "c5/d6/b5"
put_template 3  "f0/d0/8a"
put_template 4  "ba/d3/f2"
put_template 5  "d8/cb/e9"
put_template 6  "ac/d9/de"
put_template 7  "ce/d2/ca"
put_template 8  "d9/dc/dd"
put_template 9  "f0/d6/d3"
put_template 10 "d3/e0/c7"
put_template 11 "f4/db/a6"
put_template 12 "cb/de/f5"
put_template 13 "e1/d7/ee"
put_template 14 "c0/e2/e6"
put_template 15 "da/dd/d7"

color_foreground="de/dc/d3"
color_background="31/5c/78"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "315c78"
  put_template_custom Pi "daddd7"
  put_template_custom Pj "54768a"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "f0d08a"
  put_template_custom Pm "315c78"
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
