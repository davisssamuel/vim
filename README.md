My Vim 8.0 configuration. Made for Rust development. Used as a reference for my air-gapped work environment.

---

Clone this repo and its submodules to your home directory:

```
git clone --recurse-submodules --shallow-submodules https://github.com/davisssamuel/vim
```

Add the following to your `~/.vimrc`:

```
source ~/.vim/config/options.vim
source ~/.vim/config/keymaps.vim
source ~/.vim/config/autocmds.vim
source ~/.vim/config/lsp.vim
source ~/.vim/config/fzf.vim
```

---

Preview uses the `slate_modern` colorscheme. This config now uses [graphite.vim](https://github.com/davisssamuel/graphite.vim). Font is JetBrains Mono.

![screenshot](screenshot.png)
