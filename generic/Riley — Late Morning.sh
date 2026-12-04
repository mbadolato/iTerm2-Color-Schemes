#!/bin/sh
# Riley — Late Morning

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
put_template 0  "24/2f/3d"
put_template 1  "b9/16/00"
put_template 2  "21/77/1a"
put_template 3  "82/5b/00"
put_template 4  "3d/5a/bd"
put_template 5  "97/3f/6f"
put_template 6  "00/6f/84"
put_template 7  "b7/b8/b0"
put_template 8  "6c/72/78"
put_template 9  "aa/14/00"
put_template 10 "08/6f/00"
put_template 11 "77/53/00"
put_template 12 "30/4c/c0"
put_template 13 "93/2d/68"
put_template 14 "00/66/79"
put_template 15 "de/de/d9"

color_foreground="17/20/2b"
color_background="f0/f1/e9"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "17202b"
  put_template_custom Ph "f0f1e9"
  put_template_custom Pi "060e18"
  put_template_custom Pj "c6d9f2"
  put_template_custom Pk "17202b"
  put_template_custom Pl "d33d29"
  put_template_custom Pm "f0f1e9"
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
