#!/bin/sh
# One Dark Classic - Cool Light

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
put_template 0  "d8/dc/e4"
put_template 1  "ed/4b/3f"
put_template 2  "45/a3/45"
put_template 3  "9c/66/00"
put_template 4  "37/75/ff"
put_template 5  "ac/09/ab"
put_template 6  "00/84/c4"
put_template 7  "7d/83/8e"
put_template 8  "9c/a2/ad"
put_template 9  "ed/4b/3f"
put_template 10 "45/a3/45"
put_template 11 "9c/66/00"
put_template 12 "37/75/ff"
put_template 13 "ac/09/ab"
put_template 14 "00/84/c4"
put_template 15 "32/3b/4a"

color_foreground="32/3b/4a"
color_background="f6/fa/ff"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "323b4a"
  put_template_custom Ph "f6faff"
  put_template_custom Pi "323b4a"
  put_template_custom Pj "d8dce4"
  put_template_custom Pk "323b4a"
  put_template_custom Pl "323b4a"
  put_template_custom Pm "f6faff"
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
