if status is-interactive
    if test -x /usr/bin/zoxide
        zoxide init fish | source
    end
    if test -x /usr/bin/direnv
        direnv hook fish | source
    end
    if test -x /usr/bin/trash
        abbr -a rm trash
    end
    if test -x /usr/bin/eza
        abbr -a l 'eza -albgh --icons=always'
        abbr -a ll 'eza -lbgh --icons=always'
        abbr -a ls eza
        abbr -a la 'ls -a'
    end
    if test -x /usr/bin/git
        abbr -a ga git add
        abbr -a gb git branch
        abbr -a gco git checkout
        abbr -a gcb git checkout -b
        abbr -a gc git commit
        abbr -a gca git commit --all
        abbr -a gd git diff
        abbr -a gf git fetch
        abbr -a gm git merge
        abbr -a gl git pull
        abbr -a gp git push
        abbr -a grst git restore --staged
        abbr -a gst git status
        abbr -a gcm 'git checkout (git_main_branch)'
        abbr -a gcd 'git checkout (git_develop_branch)'
        alias glol='git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset"'
        function git_main_branch
            git rev-parse --git-dir &>/dev/null; or return
            for ref in refs/{heads,remotes/{origin,upstream}}/{main,trunk,mainline,default,master}
                if git show-ref -q --verify $ref
                    basename $ref
                    return 0
                end
            end
            echo master
            return 1
        end
        function git_develop_branch
            git rev-parse --git-dir &>/dev/null; or return
            for branch in dev devel develop development
                git show-ref -q --verify refs/heads/$branch
                echo $branch
                return 0
            end
            echo develop
            return 1
        end
    end
    function ...
        ../..
    end
    function ....
        ../../..
    end
    # Commands to run in interactive sessions can go here
end
