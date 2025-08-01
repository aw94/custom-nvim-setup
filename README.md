# Required
### For dotnet debugging
netcoredbg - https://github.com/Samsung/netcoredbg
netcoredbg macOS arm64 - https://github.com/Cliffback/netcoredbg-macOS-arm64.nvim

### Keymappings

This configuration includes a set of useful keymaps for diagnostics, debugging, navigation, and more.


| Keybinding        | Mode(s)     | Description                    |
|-------------------|-------------|--------------------------------|
| `<leader>y`       | `n`, `v`    | Yank to clipboard              |
| `<Esc>`           | `t`         | Exit terminal mode             |
| `<leader>?`       | `n`         | Show buffer-local keymaps      |

---

## 🧠 Diagnostics & LSP

| Keybinding        | Description                    |
|-------------------|--------------------------------|
| `<leader>d`       | Diagnostics group (prefix only)|
| `<leader>da`      | Code Action                    |
| `<leader>df`      | Format Code                    |
| `<leader>dn`      | Go to Next Diagnostic          |
| `<leader>dp`      | Go to Previous Diagnostic      |
| `<leader>dd`      | Show Diagnostic at Cursor      |

---

## 🐞 Debugging (DAP)

| Keybinding        | Description                    |
|-------------------|--------------------------------|
| `<F5>`            | Start/Continue Debugging       |
| `<F10>`           | Step Over                      |
| `<F11>`           | Step Into                      |
| `<F12>`           | Step Out                       |
| `<leader>b`       | Toggle Breakpoint              |
| `<leader>dq`      | Terminate Debug Session        |
| `<leader>du`      | Toggle DAP UI                  |

---

## 📁 Files & Tools

| Keybinding        | Description                    |
|-------------------|--------------------------------|
| `<leader>e`       | Toggle NvimTree File Explorer  |
| `<leader>ff`      | Find Files (Telescope)         |

