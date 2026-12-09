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
    tmux-project       workspace for the current folder: work pane,
                       terminal and a live commit graph (run again to return)
    tmux-project ~/Projects/forge-ui    same, for another folder
    tmux-project -d    create it without opening it
    tmux               start a plain session
    Ctrl+B, release, then the key. Plain Ctrl+B: with Shift, Alacritty
    opens its own search bar. The mouse also works: click a pane.
    Ctrl+B then %      split left and right
    Ctrl+B then "      split top and bottom
    Ctrl+B then arrow  move between panes
    Ctrl+B then c      new window
    Ctrl+B then n / p  next or previous window
    Ctrl+B then 0 1 2  go to that window number
    Ctrl+B then w      list all windows and panes to pick one
    Ctrl+B then z      zoom the current pane to full screen (again to undo)

    Resize a pane
    drag the border    with the mouse (easiest)
    Ctrl+B then Ctrl+arrow   one line or column at a time
    Ctrl+B then Alt+arrow    five at a time

    Leave and close
    Ctrl+B then d      leave the session running in the background
    tmux attach        return to it
    exit (or Ctrl+D)   close the current pane; the last pane closes the session
    Ctrl+B then x      close the current pane (asks y to confirm)
    Ctrl+B then &      close the current window (asks y to confirm)
    tmux ls            list sessions
    tmux kill-session -t NAME   close one workspace (all its panes)
    tmux kill-server   close every session, from a plain terminal
