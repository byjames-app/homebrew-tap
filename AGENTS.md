# byJames Homebrew Tap (`byjames-app/homebrew-tap`)

- **总工作台锚点**：`~/Desktop/byjames-studio`（产品单一真源见 `studio-manifest.json`）。
- **同步发版**：更新 `byjames-studio/site/downloads/*.dmg` 后，在总工作台运行 `node scripts/sync-homebrew-tap.mjs` 自动同步 Cask 版本号与 SHA-256，并在本仓库提交推送。
- **验证门禁**：每次修改 Cask 后运行 `brew audit --cask` / `brew style` 校验语法与字段规范，确保零错误。
