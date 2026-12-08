cask "axon-llm-dispenser" do
  version "0.7.0"
  sha256 "c7bc7e5f224da4062f326af3fed0455f752753d99ea58626ea61b9ac40d4c47a"

  url "https://github.com/dncore/axon-llm-dispenser/releases/download/v#{version}/axon-llm-dispenser-macos-v#{version}.zip"
  name "Axon"
  desc "把自有的 OpenAI 兼容网关一键配置到各 Agent 工具"
  homepage "https://github.com/dncore/axon-llm-dispenser"

  app "Axon.app"

  # 更新前先退出运行中的旧版(否则旧二进制仍在内存运行,brew 直接替换 bundle 后旧版继续跑)
  preflight_steps do
    run "/usr/bin/osascript", args: ["-e", 'tell application "Axon" to quit'], must_succeed: false
  end

  # 应用为 ad-hoc 签名(未公证):安装后自动移除 quarantine,避免 Gatekeeper 拦截
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Axon.app"]
  end

  caveats <<~EOS
    Axon 为 ad-hoc 签名(未公证)。如仍被 Gatekeeper 拦截:
      终端执行:  xattr -dr com.apple.quarantine "/Applications/Axon.app"
      或:        右键应用 → 打开 → 再点「打开」
  EOS

  zap trash: "~/Library/Application Support/com.axonllm.dispenser"
end
