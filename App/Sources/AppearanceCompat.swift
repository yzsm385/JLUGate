import SwiftUI

/// 单一 App 支持 macOS 14 及以上。
///
/// - macOS 26 起：菜单栏面板在系统允许时使用 Liquid Glass；
/// - macOS 14 / 15：自动退化为普通材质 + 描边，不引用不可用的玻璃 API；
/// - 设置里的「兼容模式」或环境变量 `JLUGATE_COMPAT=1` 可手动关闭玻璃。
///
/// 独立窗口（向导 / 设置 / 详情 / 门户）始终使用普通材质：`glassEffect` 在自建
/// NSWindow 的显示周期里曾触发 AppKit 异常，菜单栏面板外的界面不冒险启用。
enum AppearanceCompat {
    /// 运行时开关：旧系统即使没手动关，`#available(macOS 26.0, *)` 也会让玻璃路径不可达。
    nonisolated(unsafe) static var useGlass: Bool = {
        ProcessInfo.processInfo.environment["JLUGATE_COMPAT"] == "1" ? false : true
    }()

    static func apply(configFlag: Bool) {
        if ProcessInfo.processInfo.environment["JLUGATE_COMPAT"] == "1" { return }
        useGlass = !configFlag
    }
}

/// 用普通 EnvironmentKey，避免 `@Entry` 在旧系统 / 旧 SDK 上的可用性差异。
private struct GlassAllowedKey: EnvironmentKey {
    static let defaultValue: Bool = false
}

extension EnvironmentValues {
    /// 当前窗口是否允许液态玻璃（只有菜单栏面板是 true）。
    var glassAllowed: Bool {
        get { self[GlassAllowedKey.self] }
        set { self[GlassAllowedKey.self] = newValue }
    }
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

    /// 独立窗口里一律禁用玻璃。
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
        // `glassEffect` 是 macOS 26 才有的 API，必须用 #available 挡住；
        // 否则旧系统会因找不到 selector 直接崩溃。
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
