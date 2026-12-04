#!/bin/sh
# One Dark Classic - Darker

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
put_template 0  "0e/10/13"
put_template 1  "e5/55/61"
put_template 2  "8e/bd/6b"
put_template 3  "e2/b8/6b"
put_template 4  "4f/a6/ed"
put_template 5  "bf/68/d9"
put_template 6  "48/b0/bd"
put_template 7  "a0/a8/b7"
put_template 8  "53/59/65"
put_template 9  "e5/55/61"
put_template 10 "8e/bd/6b"
put_template 11 "e2/b8/6b"
put_template 12 "4f/a6/ed"
put_template 13 "bf/68/d9"
put_template 14 "48/b0/bd"
put_template 15 "a0/a8/b7"

color_foreground="a0/a8/b7"
color_background="1f/23/29"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "a0a8b7"
  put_template_custom Ph "1f2329"
  put_template_custom Pi "a0a8b7"
  put_template_custom Pj "323641"
  put_template_custom Pk "a0a8b7"
  put_template_custom Pl "a0a8b7"
  put_template_custom Pm "1f2329"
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
