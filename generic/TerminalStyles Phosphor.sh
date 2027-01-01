#!/bin/sh
# TerminalStyles Phosphor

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
put_template 0  "02/0d/02"
put_template 1  "b3/74/00"
put_template 2  "1f/aa/3f"
put_template 3  "c2/8f/00"
put_template 4  "2f/9e/5f"
put_template 5  "3a/a8/6f"
put_template 6  "24/b0/6a"
put_template 7  "8f/dc/9b"
put_template 8  "2f/6b/3a"
put_template 9  "ff/b0/00"
put_template 10 "33/ff/5e"
put_template 11 "ff/c7/33"
put_template 12 "5f/d9/8f"
put_template 13 "72/e0/a2"
put_template 14 "4c/e6/a0"
put_template 15 "d6/ff/e0"

color_foreground="33/ff/5e"
color_background="02/0d/02"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "33ff5e"
  put_template_custom Ph "020d02"
  put_template_custom Pi "33ff5e"
  put_template_custom Pj "14401f"
  put_template_custom Pk "33ff5e"
  put_template_custom Pl "ffb000"
  put_template_custom Pm "020d02"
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
