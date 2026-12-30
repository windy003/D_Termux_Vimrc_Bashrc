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
    local line="$READLINE_LINE"
    local word def prefix rest seen=" "
    while [[ $line =~ ^([[:space:]]*)([^[:space:]\;\&\|\(\)\<\>]+)(.*)$ ]]; do
        prefix=${BASH_REMATCH[1]}
        word=${BASH_REMATCH[2]}
        rest=${BASH_REMATCH[3]}
        case "$seen" in *" $word "*) break ;; esac
        def=$(alias "$word" 2>/dev/null) || break
        def=${def#*=}
        eval "def=$def"
        seen+="$word "
        line="$prefix$def$rest"
    done
    READLINE_LINE="$line"
    READLINE_POINT=${#line}
}

bind -x '"\C-x\C-e": expand_aliases_recursively'