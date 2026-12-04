#!/bin/sh
# Wake Up Bell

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
put_template 0  "30/2a/20"
put_template 1  "9b/4b/3f"
put_template 2  "43/64/40"
put_template 3  "83/5f/1c"
put_template 4  "39/6a/89"
put_template 5  "7f/5a/78"
put_template 6  "34/6d/69"
put_template 7  "66/56/46"
put_template 8  "23/1f/17"
put_template 9  "71/37/2e"
put_template 10 "31/49/2f"
put_template 11 "60/45/14"
put_template 12 "2a/4d/64"
put_template 13 "5d/42/58"
put_template 14 "26/50/4d"
put_template 15 "4a/3f/33"

color_foreground="23/2b/24"
color_background="f5/e6/bd"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "232b24"
  put_template_custom Ph "f5e6bd"
  put_template_custom Pi "4a3f33"
  put_template_custom Pj "436440"
  put_template_custom Pk "fefeff"
  put_template_custom Pl "835f1c"
  put_template_custom Pm "f5e6bd"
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
