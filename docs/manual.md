# Terminal manual

Press q to leave. One topic only: term --manual fzf

## zoxide (jump between folders)
    cd proj            jump to the best match you have visited
    cd dot files       match several words
    zi                 pick the folder from a list
    cd -               go back to the previous folder

## fzf (fuzzy finder)
    Ctrl+R             search command history
    Ctrl+T             insert a file path into the command
    Alt+C              pick a folder and go into it (macOS: left Option+C)
    vim **<Tab>        fuzzy-complete a path

## ripgrep (search inside files)
    rg word            search the current folder
    rg -i word         ignore upper and lower case
    rg -l word         only list file names
    rg -t py word      only Python files
    rg --hidden word   include hidden files

## fd (find files by name)
    fd name            find files and folders matching name
    fd -e md           by extension
    fd -t d src        folders only
    fd -H env          include hidden files

## eza (list files)
    ls                 grid with icons, sorted by date
    lt                 two-level tree, sorted by date
    tre                two-level tree, skips git-ignored files
    tre -L 4           go deeper

## bat (view files)
    bat file           show with syntax highlighting
    bat -n file        with line numbers only
    bat -p file        plain, no decorations

## completion and suggestions
    Tab                complete; press again to move through the menu
    Right arrow        accept the grey suggestion
    red command        it does not exist or is mistyped

## git-delta (readable diffs)
    git diff           shown through delta automatically
    git show           same for a commit
    n / N              next or previous file

## claude (inside and around Claude Code)
    ! git lg                  run a shell command inside a session
    ! tre                     file tree inside a session
    claude --bg "task"        start a session in the background
    claude agents             list and manage background sessions
    claude attach <name>      open one of them
    claude -w <name>          new session in its own git worktree
    claude -n <name>          name a session
    claude -c                 continue the last conversation

## git shortcuts
    git st             short status
    git lg             last 20 commits as a graph

## tmux (panes and sessions)
    tmux               start a session
    Ctrl+B then %      split left and right
    Ctrl+B then "      split top and bottom
    Ctrl+B then arrow  move between panes
    Ctrl+B then c      new window
    Ctrl+B then d      leave the session running
    tmux attach        return to it
