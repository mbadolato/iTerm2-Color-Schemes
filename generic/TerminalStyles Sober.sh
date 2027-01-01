#!/bin/sh
# TerminalStyles Sober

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
put_template 0  "0a/0a/0a"
put_template 1  "a8/50/50"
put_template 2  "6e/8e/6e"
put_template 3  "a8/98/78"
put_template 4  "7a/99/99"
put_template 5  "8a/7a/8a"
put_template 6  "8a/9b/9b"
put_template 7  "d5/d5/d5"
put_template 8  "4a/4a/4a"
put_template 9  "c8/78/78"
put_template 10 "8e/ae/8e"
put_template 11 "c8/b8/98"
put_template 12 "9a/b8/b8"
put_template 13 "aa/9a/aa"
put_template 14 "a8/b9/b9"
put_template 15 "f0/f0/f0"

color_foreground="d5/d5/d5"
color_background="0a/0a/0a"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "d5d5d5"
  put_template_custom Ph "0a0a0a"
  put_template_custom Pi "d5d5d5"
  put_template_custom Pj "2e2e2e"
  put_template_custom Pk "d5d5d5"
  put_template_custom Pl "d5d5d5"
  put_template_custom Pm "0a0a0a"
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
