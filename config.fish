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
        alias glol='git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset"'
    end
    function ...
      ../..
    end
    function ....
      ../../..
    end
    # Commands to run in interactive sessions can go here
end
