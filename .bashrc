cd    /storage/emulated/0/1/IME_Yaml/D_IME_Yaml/

alias  la='ls -a'

alias h='history'


PROMPT_COMMAND="history -a; $PROMPT_COMMAND"

alias  f='git fetch ; git status'


alias  ok='git add . ; git commit -m "ok" ; git push'

alias  vp='vim  pinyin_simp.dict.yaml'
alias  rp='rm  pinyin_simp.dict.yaml'


alias  gp='git pull'

alias  yls='yt-dlp  --list-subs '

export  T='/storage/emulated/0/1/D_Termux_Vimrc_Bashrc'




alias  hant='.  ${T}/hant.sh'


alias  rs='rm *.srt'



expand_aliases_recursively() {
    local original_line="$READLINE_LINE"
    local expanded_line
    while true; do
        expanded_line=$(history -p "$original_line")
        if [ "$expanded_line" = "$original_line" ]; then
            break
        fi
        original_line="$expanded_line"
    done
    READLINE_LINE="$original_line"
    READLINE_POINT=${#original_line}
}

bind '"\C-x\C-e": expand_aliases_recursively'