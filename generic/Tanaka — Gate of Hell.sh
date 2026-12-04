#!/bin/sh
# Tanaka — Gate of Hell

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
put_template 0  "15/04/05"
put_template 1  "ed/4b/43"
put_template 2  "a3/b7/38"
put_template 3  "f0/9c/17"
put_template 4  "9a/76/d4"
put_template 5  "df/4e/92"
put_template 6  "69/ae/d5"
put_template 7  "d3/c0/b1"
put_template 8  "96/70/69"
put_template 9  "ff/84/3f"
put_template 10 "ce/d4/47"
put_template 11 "fa/d9/57"
put_template 12 "c0/9a/eb"
put_template 13 "f3/83/bb"
put_template 14 "98/d1/ec"
put_template 15 "fb/f1/dc"

color_foreground="f0/de/c9"
color_background="2c/0a/0c"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "f0dec9"
  put_template_custom Ph "2c0a0c"
  put_template_custom Pi "fef0d4"
  put_template_custom Pj "6f1916"
  put_template_custom Pk "f0dec9"
  put_template_custom Pl "ff9044"
  put_template_custom Pm "2c0a0c"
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
