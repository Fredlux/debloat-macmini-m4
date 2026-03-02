# 🖥️ Mac Mini M4 Debloat Script

A bash script to optimize macOS (specifically Mac Mini M4) for AI workloads like **OpenClaw**, **Ollama**, and local model inference.

## ✨ What It Does

- 🗑️ Removes bloat apps (Game Center, TV, Books, Home, Chess)
- ⚙️ Disables unnecessary background services & diagnostics
- ⚡ Increases file descriptor limits for high-load tasks
- 🔋 Configures power settings for performance
- 🤖 Sets up Ollama environment variables & CPU threading
- 🧹 Clears system caches
- 🔄 Auto-backs up `.zshrc` and injects optimizations

## 🚀 Usage

```bash
# Clone or copy this repo
sudo ./debloat.sh
```

⚠️ **Requires `sudo`** — some operations need admin access.

After running, reboot to apply all changes:
```bash
sudo reboot
```

## 📋 Output Summary

At the end, you’ll see:
- ✅ Complete debloat summary
- 📊 Current free RAM & CPU load
- 💡 Reboot instruction

## 🔧 Optimizations Applied

| Category          | Change                                                                 |
|-------------------|------------------------------------------------------------------------|
| **Applications**  | Uninstall bloat (TV, Books, Game Center, Home, Chess)                 |
| **Services**      | Disable crash reporter, Finder animations, diagnostic uploads         |
| **Memory/CPU**    | `kern.maxfiles=65536`, `kern.maxfilesperproc=65536`                   |
| **Power**         | `sleep 0`, `displaysleep 30`, `disksleep 10`, `hibernatemode 0`       |
| **Ollama**        | `OLLAMA_NUM_THREAD=4`, `OLLAMA_NUM_PARALLEL=2`, `OLLAMA_ORIGINS="*"`  |
| **Shell**         | Auto-backup of `.zshrc`, appends optimized settings                   |

## 🛠️ Requirements

- macOS (tested on Sonoma / Sequoia)
- Mac Mini M4 (or similar M-series)
- `sudo` access

## 📝 Notes

- Backup is auto-created at `~/.zshrc.backup.YYYYMMDD_HHMMSS`
- Only **adds** to `/etc/sysctl.conf` — won’t overwrite existing entries
- Idempotent: safe to re-run, but check logs if unsure

## 🤝 Contributing

PRs welcome! For major changes, open an issue first.

## 📜 License

MIT — do whatever you want with it. 🎉

---

*Optimized for local AI on Apple Silicon.*
