#!/bin/sh
# Blade Runner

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
put_template 0  "3b/46/58"
put_template 1  "f2/24/5c"
put_template 2  "34/ba/9a"
put_template 3  "ff/d0/88"
put_template 4  "38/78/d0"
put_template 5  "ff/28/70"
put_template 6  "1d/b6/bd"
put_template 7  "e8/ee/f5"
put_template 8  "60/68/70"
put_template 9  "ff/87/6d"
put_template 10 "72/e7/cc"
put_template 11 "fe/f9/98"
put_template 12 "62/c8/ff"
put_template 13 "ff/83/a8"
put_template 14 "84/f9/fc"
put_template 15 "ff/ff/ff"

color_foreground="e8/ee/f5"
color_background="14/1a/28"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "e8eef5"
  put_template_custom Ph "141a28"
  put_template_custom Pi "e8eef5"
  put_template_custom Pj "1858a8"
  put_template_custom Pk "e8eef5"
  put_template_custom Pl "ff2870"
  put_template_custom Pm "141a28"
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
