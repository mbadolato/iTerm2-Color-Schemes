#!/bin/sh
# Riley — Ka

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
put_template 0  "19/3d/6b"
put_template 1  "fa/85/65"
put_template 2  "66/c0/93"
put_template 3  "dd/9d/30"
put_template 4  "7c/af/e8"
put_template 5  "df/8d/b5"
put_template 6  "51/b9/e0"
put_template 7  "b4/e0/ef"
put_template 8  "3c/7d/9a"
put_template 9  "ff/b6/a5"
put_template 10 "93/de/b6"
put_template 11 "f2/c3/6a"
put_template 12 "a5/cf/fe"
put_template 13 "fa/b2/d3"
put_template 14 "85/d8/f5"
put_template 15 "df/f6/ff"

color_foreground="f7/e6/c7"
color_background="09/26/4a"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "f7e6c7"
  put_template_custom Ph "09264a"
  put_template_custom Pi "fff8ea"
  put_template_custom Pj "004868"
  put_template_custom Pk "f7e6c7"
  put_template_custom Pl "e7a226"
  put_template_custom Pm "09264a"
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
