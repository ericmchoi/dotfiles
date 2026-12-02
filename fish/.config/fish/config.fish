set -gx EDITOR hx
set -gx VISUAL hx
fish_add_path -p $HOME/.local/bin $HOME/.docker/bin

if status is-interactive
    set -g fish_greeting
    set -g fish_prompt_pwd_dir_length 0

    set -gx FZF_DEFAULT_COMMAND 'rg --files --hidden --glob "!.git/*" --glob "!.jj/*"'
    set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
    fzf --fish | source
    zoxide init fish | source

    mise activate fish | source
end
