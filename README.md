# homebrew-mnemo

[mnemo](https://github.com/nekoleamo/mnemo) 的 Homebrew tap —— 本地优先的 agent 记忆层
（单文件 SQLite，运行期零模型）。

```bash
brew install nekoleamo/mnemo/mnemo
mnemo version        # v0.5.4
mnemo setup          # 探测 harness → 登记源 → 首索引 → 写 MCP 配置 → 体检
```

升级 / 卸载：

```bash
brew upgrade mnemo
brew uninstall mnemo
```

## 这个仓库里有什么

`Formula/mnemo.rb` 由 mnemo 仓库的 `scripts/gen-packaging.sh` 渲染（版本号与四个平台的
sha256 都取自当次 release 的真实产物），**别在这里手改** —— 改了就与产物对不上，`sha256 mismatch`
会把安装挡住。发版流程在 mnemo 仓库的 `packaging/README.md`。

公式里的 `bin.install Dir["*/mnemo"].first` 依赖产物目录名（`mnemo_vX.Y.Z_<os>_<arch>/mnemo`），
`test do` 会跑一次 `mnemo version`，所以装坏了 `brew test mnemo` 会红。

## 其它装法

- 一行脚本：`curl -fsSL https://raw.githubusercontent.com/nekoleamo/mnemo/main/scripts/install.sh | sh`
- Windows：`scoop bucket add mnemo https://github.com/nekoleamo/scoop-mnemo` + `scoop install mnemo`
- 手动：到 [Releases](https://github.com/nekoleamo/mnemo/releases) 下 tar.gz 与 `SHA256SUMS` 自验
