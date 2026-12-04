#!/bin/sh
# Dreidel Spin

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
put_template 0  "d5/d8/d9"
put_template 1  "ef/d3/cf"
put_template 2  "d8/e3/cd"
put_template 3  "f7/e4/bd"
put_template 4  "b0/cc/f1"
put_template 5  "d3/c6/e7"
put_template 6  "b5/dd/e1"
put_template 7  "d8/db/d5"
put_template 8  "df/e1/e2"
put_template 9  "f3/de/db"
put_template 10 "e1/ea/d9"
put_template 11 "f9/ea/cd"
put_template 12 "c3/d8/f4"
put_template 13 "de/d4/ed"
put_template 14 "c7/e5/e8"
put_template 15 "e1/e4/df"

color_foreground="de/dc/d3"
color_background="29/48/7b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dedcd3"
  put_template_custom Ph "29487b"
  put_template_custom Pi "e1e4df"
  put_template_custom Pj "4d668d"
  put_template_custom Pk "dedcd3"
  put_template_custom Pl "f7e4bd"
  put_template_custom Pm "29487b"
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
