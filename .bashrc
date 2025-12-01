# ignora comando vazio
export HISTCONTROL=ignorespace

# seta o formato do timestamp (parece nao estar funcionando no Git Bash for Windows) 
export HISTTIMEFORMAT="%f %T "

# seta o tamanho maximo do arquivo de historico e o tamanho maximo do histórico
export HISTFILESIZE=100000000
export HISTSIZE=10000000

# faz os comandos serem incluídos no histórico, e não substituídos
shopt -s histappend

# ajusta as linhas de comando quebradas ao redimencionar a janela do terminal
shopt -s checkwinsize

# cria o arquivo de backup do histórico se ele não existir
if [ -f ~/bh.bkp ]; then
    touch ~/bh.bkp
fi

# Uncomment to set the history file to the backup file.
# I do not know exactly when the default history file will cleaned up.
#HISTFILE=~/bh.bkp

# alias que copia o histórico para o arquivo de backup
alias savehist='cd ~/ > /dev/null && tail -n 2 .bash_history >> ~/bh.bkp && cd - > /dev/null'

# ls agora mostra arquivos ocultos, mostra o que é pasta e fica colorido
alias ls='ls -Fa --color=auto'

# printenv ordenado
alias printenv='printenv | sort'

# muda a cor do terminal para cinza ao conectar no remoto (protege contra executar comandos locais no host remoto por acidente)
alias ssh='echo -ne "\e]11;#333333\e\\"; ssh'

# alias para listar os volumes do docker de forma mais amigável
alias volumes='docker inspect --format"{{ range \$value := .Mounts }}{{print \"\n\"}}{{\$value}}{{end}}"'

# history:
# -a        append history lines from this session to the history file
# -c        clear the history list by deleting all of the entries
# -r        read the history file and append the contents to the history list
# savehist  copia o histórico para o arquivo de backup
# $PROMPT_COMMAND  executa o comando após os comandos anteriores
export PROMPT_COMMAND="history -a; history -c; history -r; savehist; $PROMPT_COMMAND"
export SYCL_DEVICE_FILTER=opencl:gpu:0
