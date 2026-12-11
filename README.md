My Vim 8.0 configuration. Made as a reference for developing Rust on my air-gapped work environment.

---

Clone this repo and its submodules to your home directory:

```
git clone --recurse-submodules https://github.com/davisssamuel/vim.git
```

Add the following to your `~/.vimrc`:

```
source ~/.vim/config/options.vim
source ~/.vim/config/keymaps.vim
source ~/.vim/config/autocmds.vim
source ~/.vim/config/lsp.vim
```

---

Configuration preview. Font is JetBrains Mono.

![screenshot](screenshot.png)
