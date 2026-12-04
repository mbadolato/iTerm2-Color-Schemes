#!/bin/sh
# Great Hall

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
put_template 0  "21/1c/19"
put_template 1  "d6/9b/8c"
put_template 2  "ae/c5/9a"
put_template 3  "d6/bd/89"
put_template 4  "9f/bb/d2"
put_template 5  "c5/a2/b7"
put_template 6  "99/c7/be"
put_template 7  "d1/c8/b8"
put_template 8  "9f/9d/9c"
put_template 9  "e1/b6/ab"
put_template 10 "c4/d5/b5"
put_template 11 "e1/cf/a9"
put_template 12 "b9/cd/de"
put_template 13 "d5/bb/ca"
put_template 14 "b5/d6/d0"
put_template 15 "dd/d7/cb"

color_foreground="ef/ea/dd"
color_background="39/31/2f"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "efeadd"
  put_template_custom Ph "39312f"
  put_template_custom Pi "ddd7cb"
  put_template_custom Pj "5d5652"
  put_template_custom Pk "efeadd"
  put_template_custom Pl "d6bd89"
  put_template_custom Pm "39312f"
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
