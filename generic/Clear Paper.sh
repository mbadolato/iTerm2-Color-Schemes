#!/bin/sh
# Clear Paper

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
put_template 0  "1a/17/13"
put_template 1  "89/19/19"
put_template 2  "09/52/25"
put_template 3  "59/43/00"
put_template 4  "0a/3c/8c"
put_template 5  "6b/1a/63"
put_template 6  "00/4d/61"
put_template 7  "3d/37/2f"
put_template 8  "4a/42/39"
put_template 9  "8b/17/1c"
put_template 10 "09/52/27"
put_template 11 "5a/43/00"
put_template 12 "13/41/9a"
put_template 13 "78/1e/72"
put_template 14 "00/4d/62"
put_template 15 "26/22/1c"

color_foreground="1a/17/13"
color_background="fa/f7/f0"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "1a1713"
  put_template_custom Ph "faf7f0"
  put_template_custom Pi "1a1713"
  put_template_custom Pj "f5e08c"
  put_template_custom Pk "1a1713"
  put_template_custom Pl "1a1713"
  put_template_custom Pm "faf7f0"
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
