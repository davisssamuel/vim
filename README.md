My Vim (8.0+) configuration. Made for Rust development.

Used as a reference for Vim 8.0 on the air-gapped environment at work.

---

Requirements:

- git
- vim (8.0+)
- rust-analyzer
- taplo


Install rust-analyzer with `rustup`:

```
rustup component add rust-analyzer
```

Install taplo with `cargo`:

```
cargo install taplo-cli --locked --features lsp
```

Clone this repo and its submodules to your home directory:

```
git clone --recurse-submodules --depth=1 -submodules https://github.com/davisssamuel/vim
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

This config includes the `slate_modern` colorscheme in `colors` but now uses [graphite.vim](https://github.com/davisssamuel/graphite.vim).
