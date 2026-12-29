.PHONY: test core-test self-test portal-self-test build release release-probe dump-login app ci clean app-compat run-app-compat package-compat

# 本工作区跑在受限沙箱里，需要把 SwiftPM 缓存/临时目录指到仓库内。
# 在普通 Mac 上这些变量是可选的（不会造成副作用）。
SANDBOX_ENV = TMPDIR=$(CURDIR)/.build/tmp CLANG_MODULE_CACHE_PATH=$(CURDIR)/.build/modulecache
SWIFT_FLAGS = --disable-sandbox --scratch-path .build --cache-path .build/cache

test:
	$(SANDBOX_ENV) swift test $(SWIFT_FLAGS)

core-test:
	$(SANDBOX_ENV) swift test $(SWIFT_FLAGS) --filter JLUGateCoreTests

# 施工机唯一能做的"联网"动作：对 127.0.0.1 的模拟网关跑完整流程
self-test:
	$(SANDBOX_ENV) swift run $(SWIFT_FLAGS) jlugate-probe --self-test --seconds 8 --keepalive 1

# 网页认证链路：对 127.0.0.1 的模拟门户跑 302 → 登录页 → POST → 204
portal-self-test:
	$(SANDBOX_ENV) swift run $(SWIFT_FLAGS) jlugate-probe --portal-self-test --seconds 6

build:
	$(SANDBOX_ENV) swift build $(SWIFT_FLAGS)

# 打包 universal CLI（CHECKLIST §10.3）
release-probe:
	$(SANDBOX_ENV) swift build -c release --arch arm64 --arch x86_64 $(SWIFT_FLAGS)
	@probe=$$(find .build -path '*/Products/Release/jlugate-probe' -type f | head -1); \
	  echo "产物：$$probe"; lipo -info "$$probe"; \
	  cp "$$probe" dist/jlugate-probe && echo "已复制到 dist/jlugate-probe（拷到有线那台 Mac 即可用）"

# 离线核对 342 字节登录包
dump-login:
	$(SANDBOX_ENV) swift run $(SWIFT_FLAGS) jlugate-probe --dump-login \
		--account 20230001 --password test-pass-2024 --salt 49cb720f \
		--hostname test-mac.local --mac 02:00:00:00:00:01

# App 工程由 XcodeGen 生成（需要 brew install xcodegen；正式签名/公证走这条路）
app:
	cd App && xcodegen generate && open JLUGate.xcodeproj

# 没有开发者账号时的本机构建：SwiftPM 产物 + ad-hoc 签名 → dist/JLU Gate.app
app-bundle:
	./scripts/app/make-app-bundle.sh

# 构建并直接运行（调试用）
run-app: app-bundle
	open "dist/JLU Gate.app"

# 旧版适配（macOS 14，无 Liquid Glass）：SwiftPM 产物 + ad-hoc 签名 → dist/JLU Gate (Compat).app
app-compat:
	./scripts/app/make-app-bundle-compat.sh

# 旧版构建并直接运行（调试用）
run-app-compat: app-compat
	open "dist/JLU Gate (Compat).app"

# 旧版便携分发包（App + 卸载脚本 + 说明，ZIP）
package-compat:
	./scripts/release/make-portable-package-compat.sh

# 便携分发包（App + 卸载脚本 + 说明，DMG）
package:
	./scripts/release/make-portable-package.sh

# 端到端：真实 App + 本地模拟门户（脚本化浏览器，无人值守）
portal-e2e:
	./scripts/dev/portal-app-e2e.sh

# 同上，但弹真实 WKWebView 登录窗（需要手点）
portal-e2e-window:
	./scripts/dev/portal-app-e2e.sh --window

# 本地跑一遍 CI 里的几件事（连接路径冻结守卫也在里面）
ci: test self-test portal-self-test
	./scripts/quality/privacy-scan.sh
	./scripts/quality/connection-guard.sh

clean:
	rm -rf .build
