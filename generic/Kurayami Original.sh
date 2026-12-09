#!/bin/sh
# Kurayami Original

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
put_template 0  "17/17/21"
put_template 1  "fb/49/34"
put_template 2  "36/f5/7a"
put_template 3  "fa/bd/2f"
put_template 4  "83/a5/98"
put_template 5  "d3/86/9b"
put_template 6  "9e/c0/cc"
put_template 7  "fe/80/19"
put_template 8  "5c/5c/70"
put_template 9  "ff/7a/7a"
put_template 10 "4d/e0/96"
put_template 11 "ff/f5/9d"
put_template 12 "82/c4/ff"
put_template 13 "ff/6b/93"
put_template 14 "5e/f2/ef"
put_template 15 "ff/ff/ff"

color_foreground="e2/e2/ee"
color_background="0d/0d/12"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e2e2ee"
  put_template_custom Ph "0d0d12"
  put_template_custom Pi "e2e2ee"
  put_template_custom Pj "ffa8be"
  put_template_custom Pk "0d0d12"
  put_template_custom Pl "ff2e63"
  put_template_custom Pm "0d0d12"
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
