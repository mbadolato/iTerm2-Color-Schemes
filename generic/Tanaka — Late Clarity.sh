#!/bin/sh
# Tanaka — Late Clarity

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
put_template 0  "0e/20/43"
put_template 1  "ac/2f/3b"
put_template 2  "39/6f/64"
put_template 3  "82/64/01"
put_template 4  "17/62/b6"
put_template 5  "80/4f/7c"
put_template 6  "2b/6b/89"
put_template 7  "bd/b3/ac"
put_template 8  "68/72/84"
put_template 9  "e2/37/26"
put_template 10 "56/8c/81"
put_template 11 "cd/a6/09"
put_template 12 "2d/86/c8"
put_template 13 "9f/6c/9a"
put_template 14 "4a/89/a8"
put_template 15 "fe/f9/f5"

color_foreground="12/29/55"
color_background="f9/f6/f4"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "122955"
  put_template_custom Ph "f9f6f4"
  put_template_custom Pi "031741"
  put_template_custom Pj "f8e8ab"
  put_template_custom Pk "122955"
  put_template_custom Pl "1762b6"
  put_template_custom Pm "f9f6f4"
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
