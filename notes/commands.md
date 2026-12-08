# Terminal commands (Windows PowerShell)

From lesson 0.3. Full cmdlet names on the left, the short alias I type in brackets.

## Finding my way

| Command | What it does | When I use it |
|---|---|---|
| `Get-Location` (`pwd`) | Prints the folder I am in | When a file "isn't found": first check where I am |
| `Get-ChildItem` (`ls`) | Lists what is in a folder; `ls data` lists the `data` subfolder only | Before working in a folder, and before deleting anything |
| `Set-Location` (`cd`) | Moves to another folder; `cd ..` goes up one level | Moving between projects |

## Files

| Command | What it does | When I use it |
|---|---|---|
| `Get-Content file -TotalCount 5` (`cat`) | Shows the first lines of a file | A quick look at headers and columns of a data file |
| `Move-Item a b` (`mv`) | Moves or renames a file | Tidying a project |
| `Remove-Item` (`rm`) | Deletes **permanently**, no Recycle Bin | Only after `ls` on the exact same path |

## Git routine

| Command | What it does | When I use it |
|---|---|---|
| `git pull` | Brings changes from GitHub into my files | First thing, every time I start work |
| `git status` | Shows what changed and what is staged | Before every `add` and `commit` |
| `git add <file>` | Chooses files for the next commit | After `status` shows the file I expect |
| `git commit -m "..."` | Saves a snapshot **locally** | When a piece of work is done |
| `git push` | Sends my commits to GitHub | After every commit I want to share |
| `git fetch` | Updates Git's view of GitHub without touching my files | When `status` might be out of date |

## Keys

| Key | What it does |
|---|---|
| Tab | Completes file and folder names (if it doesn't, I'm in the wrong place) |
| Up arrow | Brings back the previous command |
| Ctrl+C | Stops a running command |
| Ctrl+` | Opens the terminal inside VS Code |
