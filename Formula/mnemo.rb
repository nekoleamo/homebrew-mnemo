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
  homepage "https://gitee.com/null_593_5354/mnemo"
  version "0.5.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://gitee.com/null_593_5354/mnemo/releases/download/v#{version}/mnemo_v#{version}_darwin_arm64.tar.gz"
      sha256 "e3805455bc60c3593ce6e18290ec3c8b05312fa6a53a92bd3c07cd8fbb4f4c0b"
    end
    on_intel do
      url "https://gitee.com/null_593_5354/mnemo/releases/download/v#{version}/mnemo_v#{version}_darwin_amd64.tar.gz"
      sha256 "f010d22ca93a5c3a61c68de9fd516f6f07b0748652c8790ad56bd98c717164c7"
    end
  end

  on_linux do
    on_arm do
      url "https://gitee.com/null_593_5354/mnemo/releases/download/v#{version}/mnemo_v#{version}_linux_arm64.tar.gz"
      sha256 "5df0193374b63b7e2feaa42a095647b2e8a7eba0c6a61a165678db7ed3aac13b"
    end
    on_intel do
      url "https://gitee.com/null_593_5354/mnemo/releases/download/v#{version}/mnemo_v#{version}_linux_amd64.tar.gz"
      sha256 "95cf93ed90519e5cd7d5464693cfdad8839625d6f7ffd5454247ef3b8c27f16d"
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
