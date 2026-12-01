import SwiftUI

struct PageDefaultsView: View {
    @ObservedObject private var l10n = LocalizationManager.shared
    @ObservedObject private var defaultsStore = PageDefaultsStore.shared

    var body: some View {
        let _ = l10n.language
        Form {
            Section(L10n.tr("settings.section.pageDefaults", default: "Default Page Settings")) {
                HStack {
                    Text(L10n.tr("settings.pageDefaults.caption", default: "Applied when creating new pages."))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Button(L10n.tr("settings.pageDefaults.reset", default: "Reset to Defaults")) {
                        defaultsStore.resetToFactoryDefaults()
                    }
                    .disabled(defaultsStore.defaults == PageDefaults())
                }
            }

            PagePopoverSection(settings: $defaultsStore.defaults)
            PageNavigationSection(settings: $defaultsStore.defaults)
            PageToolbarSection(settings: $defaultsStore.defaults)
        }
        .formStyle(.grouped)
    }
}
