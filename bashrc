PS1='\[\e[1;38;2;30;144;255m\]\u@\h\[\e[0m\] \[\e[38;2;160;160;255m\]\w\[\e[0m\] \[\e[31m\]\$\[\e[0m\] '
export LS_COLORS="di=38;2;160;130;255:ex=38;2;0;200;100:ln=38;2;30;144;255:*.sh=38;2;0;200;100"
alias ls='ls --color=auto'

# Non-login shells (most terminal emulators) don't source .bash_profile,
# so /etc/profile.d/cg-aliases.sh never loads without this.
[ -r /etc/profile.d/cg-aliases.sh ] && source /etc/profile.d/cg-aliases.sh
