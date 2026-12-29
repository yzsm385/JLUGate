import SwiftUI
import AppKit
import JLUGateCore

/// 设置页顶部的「基础指引」卡片。
///
/// App 只保留两件事：最基础的使用说明（统一身份认证 / 静态参数要不要填）和出口按钮。
/// 逐步操作、密码区别、MAC 在哪看、欠费与排障都已迁到 Wiki，不再在 App 里展开长教程。
struct SelfServiceGuideCard: View {
    /// 设置窗口里可以松一点
    var compact: Bool = false
    /// 当前选的接入方式；仅用于卡片标题的细微区分
    var link: String? = nil

    private var bodySize: CGFloat { compact ? 9 : 11 }
    private var titleSize: CGFloat { compact ? 10 : 12 }
    private var isDynamicWiFi: Bool { link == "jluWiFi" }

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack(spacing: 5) {
                Image(systemName: isDynamicWiFi ? "wifi" : "graduationcap")
                    .foregroundStyle(.blue)
                    .font(.system(size: titleSize))
                Text(isDynamicWiFi ? Copy.t("G01") : Copy.t("G02"))
                    .font(.system(size: titleSize, weight: .semibold))
                Spacer(minLength: 0)
            }

            Text(Copy.t("H02"))
                .font(.system(size: bodySize))
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            HelpActionButtons(bodySize: bodySize)
        }
        .padding(compact ? 9 : 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.blue.opacity(0.07),
                    in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

/// 向导里的一行版：保留一句关键提示，详细步骤去 Wiki。
struct SelfServiceHintRow: View {
    var text: String = Copy.t("G35")

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(alignment: .firstTextBaseline, spacing: 5) {
                Image(systemName: "questionmark.circle")
                    .foregroundStyle(.blue)
                    .font(.system(size: 10))
                Text(text)
                    .font(.system(size: 10))
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            HelpActionButtons(bodySize: 10)
        }
    }
}

/// 所有帮助卡片共用的两个出口：Wiki 教程 + 校园网自助平台。
private struct HelpActionButtons: View {
    var bodySize: CGFloat

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Button {
                NSWorkspace.shared.open(JLUAccessPolicy.wikiUsageURL)
            } label: {
                Label(Copy.t("H01"), systemImage: "book")
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.small)

            Button {
                NSWorkspace.shared.open(JLUAccessPolicy.selfServiceURL)
            } label: {
                Label(Copy.t("G36"), systemImage: "safari")
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .buttonStyle(.bordered)
            .controlSize(.small)
        }
        .font(.system(size: bodySize))
    }
}
