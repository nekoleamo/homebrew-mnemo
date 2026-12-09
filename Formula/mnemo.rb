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
  version "0.5.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_darwin_arm64.tar.gz"
      sha256 "ffc19a6a8329a5adb2830ab4cbd55730f04e5684860cbd6d60c104e072888059"
    end
    on_intel do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_darwin_amd64.tar.gz"
      sha256 "31661689f1be554d0fcc43b6d5cb80eff2a0c9d1f22e21ee242e48f5a9e40a3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_linux_arm64.tar.gz"
      sha256 "1a6b107562a1ac05ef31083ec0f42f744c3b1ff0822d87d8b8d232dd4364da11"
    end
    on_intel do
      url "https://github.com/nekoleamo/mnemo/releases/download/v#{version}/mnemo_v#{version}_linux_amd64.tar.gz"
      sha256 "abc07ca8096f63261266301c97fce3f788ff23120b685722c281085fb8eec3c2"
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
