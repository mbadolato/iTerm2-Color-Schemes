#!/bin/sh
# Monet — Plein Soleil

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
put_template 0  "2e/2f/22"
put_template 1  "ad/41/1c"
put_template 2  "55/69/30"
put_template 3  "9d/7b/2a"
put_template 4  "3b/66/92"
put_template 5  "8e/4c/5c"
put_template 6  "38/70/76"
put_template 7  "ad/ab/9e"
put_template 8  "64/65/54"
put_template 9  "cc/57/2a"
put_template 10 "79/88/48"
put_template 11 "bf/a1/4c"
put_template 12 "59/85/aa"
put_template 13 "ae/69/79"
put_template 14 "5d/90/96"
put_template 15 "f7/f5/ec"

color_foreground="3d/3f/2e"
color_background="eb/e9/dc"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "3d3f2e"
  put_template_custom Ph "ebe9dc"
  put_template_custom Pi "2b2d1e"
  put_template_custom Pj "bad6e4"
  put_template_custom Pk "3d3f2e"
  put_template_custom Pl "c44a21"
  put_template_custom Pm "ebe9dc"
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
