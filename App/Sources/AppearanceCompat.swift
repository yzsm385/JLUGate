import SwiftUI

/// 新版（macOS 26）与旧版适配（macOS 14+）共用同一份源代码。
///
/// - 正常构建（新版 App）：Liquid Glass 只在菜单栏面板里用，独立窗口一律普通材质；
/// - 旧版适配构建：定义 `JLUGATE_COMPAT`，完全不用 Liquid Glass，统一退化为普通材质。
///
/// 两个包的对外接口完全一致：`jluGlassCard` / `jluGlassStatus` / `glassAllowed` /
/// `plainWindowChrome`，所以其余 App 代码不需要区分版本。
#if JLUGATE_COMPAT
/// 旧版适配（macOS 14+）：**完全不用 Liquid Glass**。
///
/// `glassEffect` 是 macOS 26 才有的 API，旧系统上调用会 unrecognized selector 直接崩。
/// 这一份把所有"玻璃卡片"统一退化成普通材质（`.regularMaterial`）+ tint + 描边，
/// 保留和新版一样的接口（`jluGlassCard` / `jluGlassStatus` / `glassAllowed` / `plainWindowChrome`），
/// 这样 App 层其余代码不用改，直接编译就能跑在 macOS 14 上。
///
/// 新版（macOS 26）的 Liquid Glass 实现在 `App/Sources/AppearanceCompat.swift`，
/// 两个包分别发布、互不影响。
enum AppearanceCompat {
    /// 兼容开关：旧版里玻璃永远是关的（没有玻璃可开）。
    /// 保留这个静态变量是为了让 `AppModel` 里 `AppearanceCompat.apply(...)` 仍能编译。
    nonisolated(unsafe) static var useGlass: Bool = false

    static func apply(configFlag: Bool) {
        // 旧版不提供玻璃，兼容模式开关在这里是空操作
        useGlass = false
    }
}

private struct GlassAllowedKey: EnvironmentKey {
    static let defaultValue: Bool = false
}

extension EnvironmentValues {
    /// 当前窗口是否允许液态玻璃。旧版里永远是 false（没有玻璃）。
    /// 用 EnvironmentKey 而不是 @Entry：@Entry 在不同系统版本上可用性不一致，
    /// EnvironmentKey 从 macOS 11 起就在，最稳。
    var glassAllowed: Bool {
        get { self[GlassAllowedKey.self] }
        set { self[GlassAllowedKey.self] = newValue }
    }
}

extension View {
    /// 卡片背景：旧版一律普通材质 + 描边。
    func jluGlassCard(cornerRadius: CGFloat = 14) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius))
    }

    /// 状态卡（带 tint）。
    func jluGlassStatus(cornerRadius: CGFloat = 16, tint: Color) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius, tint: tint))
    }

    /// 独立窗口里一律禁用玻璃（旧版本来就禁，这里保持接口一致）。
    func plainWindowChrome() -> some View {
        environment(\.glassAllowed, false)
    }
}

private struct GlassCardModifier: ViewModifier {
    @Environment(\.glassAllowed) private var glassAllowed
    let cornerRadius: CGFloat
    var tint: Color?

    func body(content: Content) -> some View {
        // 旧版：无脑走普通材质。tint 给一点点底色区分状态卡。
        content
            .background((tint?.opacity(0.18) ?? Color.clear),
                        in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .background(.regularMaterial,
                        in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(Color(nsColor: .separatorColor), lineWidth: 1)
            )
    }
}
#else
/// Liquid Glass 只在**菜单栏面板**里安全。
///
/// 真机崩溃栈（2026-11-03）：
///   objc_exception_rethrow → AppKit __NSWindowGetDisplayCycleObserverForLayout
///   → NSDisplayCycleFlush → CATransaction commit → SIGABRT
/// 也就是"自建 NSWindow 里渲染玻璃卡片"会在布局/显示周期抛 ObjC 异常。
/// 结论：独立窗口（向导/设置/详情/状态/门户）一律用普通材质，菜单面板才用玻璃。
enum AppearanceCompat {
    /// 全局兼容开关（设置里的"兼容模式"或 JLUGATE_COMPAT=1）：连菜单也不再用玻璃。
    nonisolated(unsafe) static var useGlass: Bool = {
        ProcessInfo.processInfo.environment["JLUGATE_COMPAT"] == "1" ? false : true
    }()

    static func apply(configFlag: Bool) {
        if ProcessInfo.processInfo.environment["JLUGATE_COMPAT"] == "1" { return }
        useGlass = !configFlag
    }
}

extension EnvironmentValues {
    /// 当前窗口是否允许液态玻璃（只有菜单栏面板是 true）。
    @Entry var glassAllowed: Bool = false
}

extension View {
    /// 卡片背景：允许玻璃时用玻璃，否则普通材质 + 描边。
    func jluGlassCard(cornerRadius: CGFloat = 14) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius))
    }

    /// 状态卡（带 tint）。
    func jluGlassStatus(cornerRadius: CGFloat = 16, tint: Color) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius, tint: tint, interactive: true))
    }

    /// 独立窗口里一律禁用玻璃（不需要手动加环境值）。
    func plainWindowChrome() -> some View {
        environment(\.glassAllowed, false)
    }
}

private struct GlassCardModifier: ViewModifier {
    @Environment(\.glassAllowed) private var glassAllowed
    let cornerRadius: CGFloat
    var tint: Color?
    var interactive: Bool = false

    func body(content: Content) -> some View {
        // 部署目标是 14.0（旧版适配包要能在 Sonoma 启动），Liquid Glass 的
        // glassEffect 是 26.0 才有的 API，必须用 #available 挡住；否则要么
        // 编译不过，要么在旧系统上 unrecognized selector 崩溃。
        if #available(macOS 26.0, *), glassAllowed && AppearanceCompat.useGlass {
            let base = tint.map {
                content.glassEffect(.regular.tint($0.opacity(0.5)).interactive(interactive),
                                    in: .rect(cornerRadius: cornerRadius))
            } ?? content.glassEffect(.regular, in: .rect(cornerRadius: cornerRadius))
            return AnyView(base)
        }
        return AnyView(
            content
                .background((tint?.opacity(0.18) ?? Color.clear),
                            in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .background(.regularMaterial,
                            in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(Color(nsColor: .separatorColor), lineWidth: 1)
                )
        )
    }
}
#endif
