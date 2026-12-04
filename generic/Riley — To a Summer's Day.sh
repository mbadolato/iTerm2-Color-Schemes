#!/bin/sh
# Riley — To a Summer's Day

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
put_template 0  "31/31/42"
put_template 1  "dc/9d/a1"
put_template 2  "98/ba/9e"
put_template 3  "c7/ad/70"
put_template 4  "9a/b1/da"
put_template 5  "af/a9/dd"
put_template 6  "88/ba/c6"
put_template 7  "ed/e5/e9"
put_template 8  "61/61/74"
put_template 9  "f5/bd/c0"
put_template 10 "b9/d7/be"
put_template 11 "e2/cb/98"
put_template 12 "ba/cf/f3"
put_template 13 "cc/c7/f5"
put_template 14 "ac/d6/e1"
put_template 15 "f9/f3/f4"

color_foreground="ed/e5/e9"
color_background="11/11/19"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "ede5e9"
  put_template_custom Ph "111119"
  put_template_custom Pi "f9f3f4"
  put_template_custom Pj "2f3147"
  put_template_custom Pk "ede5e9"
  put_template_custom Pl "eda9ad"
  put_template_custom Pm "111119"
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
