#!/bin/sh
# One Dark Classic - Darker Light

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
put_template 0  "cf/cf/cf"
put_template 1  "d9/4c/40"
put_template 2  "47/98/46"
put_template 3  "8f/5f/00"
put_template 4  "37/6e/e8"
put_template 5  "9c/18/9a"
put_template 6  "00/7b/b2"
put_template 7  "7a/7d/82"
put_template 8  "99/9b/a1"
put_template 9  "d9/4c/40"
put_template 10 "47/98/46"
put_template 11 "8f/5f/00"
put_template 12 "37/6e/e8"
put_template 13 "9c/18/9a"
put_template 14 "00/7b/b2"
put_template 15 "31/35/3d"

color_foreground="31/35/3d"
color_background="ed/ed/ed"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "31353d"
  put_template_custom Ph "ededed"
  put_template_custom Pi "31353d"
  put_template_custom Pj "cfcfcf"
  put_template_custom Pk "31353d"
  put_template_custom Pl "31353d"
  put_template_custom Pm "ededed"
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
