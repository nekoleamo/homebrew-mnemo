# mnemo 的 Homebrew formula 模板（由 scripts/gen-packaging.sh 渲染，别直接手改）。
#
# 落点二选一：
#   A. 自建 tap（现役）：nekoleamo/homebrew-mnemo 仓库里放 Formula/mnemo.rb
#      （Homebrew 会把 `homebrew-` 前缀去掉 → tap 名是 nekoleamo/mnemo）
#      用户：brew install nekoleamo/mnemo/mnemo
#   B. 进 homebrew-core：需要 ≥75 star、≥30 天、无下载二进制硬依赖等硬门槛，晚点再说
#
# 渲染占位（实际替换见 scripts/gen-packaging.sh）：版本号与四个平台的 sha256。占位符故意不在本注
# 释里重复写 —— 写了也会被 sed 替换掉，读的人反而看不到占位符本来叫什么。
class Mnemo < Formula
  desc "Local-first memory layer for coding agents (single SQLite file)"
  homepage "https://github.com/nekoleamo/mnemo"
  version "0.5.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_darwin_arm64.tar.gz"
      sha256 "3d9561440af543680e5f9fbb012b3d766cdac991b7fc40c84537bc1e32df5400"
    end
    on_intel do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_darwin_amd64.tar.gz"
      sha256 "5ab10995daaa842bd286a6a8c935e5d0784ac8d16df15401283f8c635b8b9294"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_linux_arm64.tar.gz"
      sha256 "ed0826d596af7fa0d1fa24786813887fef4458de23a42a63991c257c745dbb41"
    end
    on_intel do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_linux_amd64.tar.gz"
      sha256 "970f9e0468c29602f625206a1fdcc30db79ad9b063a07341e8d3cdf0ab53462f"
    end
  end

  def install
    # 产物布局是**一层版本目录**（mnemo_vX.Y.Z_<os>_<arch>/mnemo + 安装脚本），但 Homebrew
    # 解包时会先剥掉单层顶层目录 —— 实测（2026-12-09）install 里 cwd 已经在那一层里面，
    # `Dir["*/mnemo"]` 是空的。两种形态都要认，且认不出时**明确报错**而不是装个空壳。
    binary = ["mnemo"] + Dir["*/mnemo"]
    binary = binary.find { |p| File.file?(p) }
    raise "产物里找不到 mnemo 可执行文件（解包布局变过？）" if binary.nil?

    bin.install binary
    # 安装脚本一起给出去：brew 装的人在离线/内网里仍能用同一套入口
    pkgshare.install "install.sh", "install.ps1" if File.exist?("install.sh") && File.exist?("install.ps1")
  end

  test do
    assert_match "mnemo", shell_output("#{bin}/mnemo version")
  end
end
