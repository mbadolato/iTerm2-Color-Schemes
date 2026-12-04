#!/bin/sh
# Pelton — Winter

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
put_template 0  "40/46/5e"
put_template 1  "ae/3e/2e"
put_template 2  "18/77/60"
put_template 3  "8e/61/15"
put_template 4  "32/62/ac"
put_template 5  "9a/3e/92"
put_template 6  "18/74/82"
put_template 7  "bd/ac/aa"
put_template 8  "7a/7f/96"
put_template 9  "91/28/1a"
put_template 10 "11/60/4d"
put_template 11 "75/50/0f"
put_template 12 "1e/4b/8f"
put_template 13 "7f/29/78"
put_template 14 "11/5d/68"
put_template 15 "f9/f7/fd"

color_foreground="38/3e/58"
color_background="f0/eb/fc"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "383e58"
  put_template_custom Ph "f0ebfc"
  put_template_custom Pi "1a2135"
  put_template_custom Pj "ecc6e7"
  put_template_custom Pk "383e58"
  put_template_custom Pl "ab54a3"
  put_template_custom Pm "f0ebfc"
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
