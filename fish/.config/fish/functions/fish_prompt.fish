function fish_prompt --description 'Write out the prompt'
    set -l last_pipestatus $pipestatus
    set -l last_status $status

    set -l normal (set_color --reset)

    set -l suffix_color (set_color brgreen)
    if test $last_status -ne 0; or contains -- (string match -r '^[1-9][0-9]*$' -- $last_pipestatus) $last_pipestatus
        set suffix_color (set_color $fish_color_status)
    end

    set -l suffix '>'
    if functions -q fish_is_root_user; and fish_is_root_user
        set suffix '#'
    end

    echo -s (prompt_login) ' ' (set_color $fish_color_cwd) (prompt_pwd) $normal (fish_vcs_prompt)
    echo -n -s $suffix_color $suffix $normal " "
end
