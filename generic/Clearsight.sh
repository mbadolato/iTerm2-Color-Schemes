#!/bin/sh
# Clearsight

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
put_template 0  "26/2c/33"
put_template 1  "ff/8a/75"
put_template 2  "75/dd/b9"
put_template 3  "ff/c7/7c"
put_template 4  "7c/c5/ff"
put_template 5  "ac/93/ff"
put_template 6  "4b/b6/b2"
put_template 7  "a3/ac/b6"
put_template 8  "72/7c/86"
put_template 9  "ff/aa/9a"
put_template 10 "89/f1/cc"
put_template 11 "ff/e1/ba"
put_template 12 "a6/d7/ff"
put_template 13 "bd/ac/ff"
put_template 14 "60/c9/c5"
put_template 15 "da/e0/e7"

color_foreground="da/e0/e7"
color_background="11/15/1b"

if [ -n "$ITERM_SESSION_ID" ]; then
  # iTerm2 proprietary escape codes
  put_template_custom Pg "dae0e7"
  put_template_custom Ph "11151b"
  put_template_custom Pi "dae0e7"
  put_template_custom Pj "24364c"
  put_template_custom Pk "dae0e7"
  put_template_custom Pl "5aa3ec"
  put_template_custom Pm "11151b"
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
