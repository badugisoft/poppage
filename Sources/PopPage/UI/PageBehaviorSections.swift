import SwiftUI

struct PagePopoverSection: View {
    @Binding var settings: PageDefaults
    var savedWidth: Double? = nil
    var savedHeight: Double? = nil
    var onResetSavedSize: (() -> Void)? = nil
    var savedZoom: Double? = nil
    var onResetSavedZoom: (() -> Void)? = nil

    @State private var showShortcutsPopover = false

    var body: some View {
        Section(L10n.tr("editor.section.popover", default: "Popover Window")) {
            Toggle(L10n.tr("editor.closeOnFocusLoss", default: "Close automatically when focus is lost"), isOn: $settings.closeOnFocusLoss)
            Toggle(L10n.tr("editor.animated", default: "Open/Close Animation"), isOn: $settings.animated)
            Toggle(isOn: $settings.enableKeyboardShortcuts) {
                HStack(spacing: 5) {
                    Text(L10n.tr("settings.shortcuts.enable", default: "Enable Keyboard Shortcuts"))
                    Button {
                        showShortcutsPopover.toggle()
                    } label: {
                        Image(systemName: "info.circle")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.borderless)
                    .help(L10n.tr("settings.section.shortcuts", default: "Keyboard Shortcuts"))
                    .popover(isPresented: $showShortcutsPopover, arrowEdge: .trailing) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(L10n.tr("settings.section.shortcuts", default: "Keyboard Shortcuts"))
                                .font(.headline)
                            Divider()
                            shortcutRow(L10n.tr("settings.shortcuts.zoomIn", default: "Zoom In"), keys: "⌘ +")
                            shortcutRow(L10n.tr("settings.shortcuts.zoomOut", default: "Zoom Out"), keys: "⌘ -")
                            shortcutRow(L10n.tr("settings.shortcuts.zoomReset", default: "Reset Zoom"), keys: "⌘ 0")
                            shortcutRow(L10n.tr("settings.shortcuts.back", default: "Back"), keys: "⌘ [")
                            shortcutRow(L10n.tr("settings.shortcuts.forward", default: "Forward"), keys: "⌘ ]")
                            shortcutRow(L10n.tr("settings.shortcuts.reload", default: "Reload"), keys: "⌘ R")
                        }
                        .padding(12)
                        .frame(width: 220)
                    }
                }
            }

            HStack {
                Text(L10n.tr("editor.defaultWidth", default: "Default Width"))
                Spacer()
                TextField("", value: $settings.width, format: .number)
                    .frame(width: 72)
                    .multilineTextAlignment(.trailing)
                Text(L10n.tr("editor.unit.pt", default: "pt"))
                    .foregroundStyle(.secondary)
                Stepper("", value: $settings.width, in: 250...1600, step: 20)
                    .labelsHidden()
            }

            HStack {
                Text(L10n.tr("editor.defaultHeight", default: "Default Height"))
                Spacer()
                TextField("", value: $settings.height, format: .number)
                    .frame(width: 72)
                    .multilineTextAlignment(.trailing)
                Text(L10n.tr("editor.unit.pt", default: "pt"))
                    .foregroundStyle(.secondary)
                Stepper("", value: $settings.height, in: 200...1200, step: 20)
                    .labelsHidden()
            }

            Text(
                settings.toolbarOverlay
                    ? L10n.tr("editor.size.captionOverlay", default: "Total size including the toolbar.")
                    : L10n.tr("editor.size.captionContent", default: "Webpage area size excluding the toolbar.")
            )
            .font(.caption)
            .foregroundStyle(.secondary)

            Toggle(L10n.tr("editor.resizable", default: "Allow Resizing"), isOn: $settings.resizable)

            Toggle(L10n.tr("editor.rememberSize", default: "Remember Modified Size"), isOn: $settings.rememberSize)
                .disabled(!settings.resizable)

            if let savedW = savedWidth, let savedH = savedHeight, let onResetSavedSize {
                HStack {
                    Text(L10n.format("editor.savedSize", default: "Saved Size: %d × %d", Int(round(savedW)), Int(round(savedH))))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Button(L10n.tr("editor.reset", default: "Reset"), action: onResetSavedSize)
                        .font(.caption)
                }
            }

            HStack {
                Text(L10n.tr("editor.defaultZoom", default: "Default Zoom"))
                Spacer()
                Text("\(Int(round(settings.defaultZoom * 100)))%")
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
                Stepper("", value: $settings.defaultZoom, in: 0.5...3.0, step: 0.1)
                    .labelsHidden()
            }
            .onChange(of: settings.defaultZoom) { _, newValue in
                let rounded = (newValue * 10).rounded() / 10
                if rounded != newValue {
                    settings.defaultZoom = rounded
                }
            }

            Toggle(L10n.tr("editor.rememberZoom", default: "Remember Modified Zoom"), isOn: $settings.rememberZoom)

            if let savedZoom, let onResetSavedZoom {
                HStack {
                    Text(L10n.format("editor.savedZoom", default: "Saved Zoom: %d%%", Int(round(savedZoom * 100))))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Button(L10n.tr("editor.reset", default: "Reset"), action: onResetSavedZoom)
                        .font(.caption)
                }
            }
        }
    }

    @ViewBuilder
    private func shortcutRow(_ title: String, keys: String) -> some View {
        HStack {
            Text(title)
                .font(.callout)
            Spacer()
            Text(keys)
                .font(.system(.caption, design: .monospaced))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(Color.secondary.opacity(0.12), in: RoundedRectangle(cornerRadius: 4))
        }
    }
}

struct PageNavigationSection: View {
    @Binding var settings: PageDefaults

    var body: some View {
        Section(L10n.tr("editor.section.navigation", default: "Links & Navigation")) {
            Toggle(L10n.tr("editor.allowNewWindows", default: "Open new window links in external browser"), isOn: $settings.allowNewWindows)

            Picker(L10n.tr("editor.navigationPolicy", default: "Page Navigation"), selection: $settings.navigationPolicy) {
                ForEach(NavigationPolicy.allCases, id: \.self) { policy in
                    Text(policy.displayName).tag(policy)
                }
            }

            Toggle(L10n.tr("editor.keepNavigatedPage", default: "Keep navigated page"), isOn: $settings.keepNavigatedPage)

            Picker(L10n.tr("editor.autoReloadOnOpen", default: "Auto-Reload on Open"), selection: $settings.autoReloadOnOpen) {
                ForEach(AutoReloadInterval.allCases, id: \.self) { interval in
                    Text(interval.displayName).tag(interval)
                }
            }
        }
    }
}

struct PageToolbarSection: View {
    @Binding var settings: PageDefaults

    var body: some View {
        Section(L10n.tr("editor.section.toolbar", default: "Bottom Toolbar")) {
            Toggle(L10n.tr("editor.toolbar.overlay", default: "Overlay on Webpage"), isOn: $settings.toolbarOverlay)
            if settings.toolbarOverlay {
                HStack {
                    Text(L10n.tr("editor.toolbar.opacity", default: "Background Opacity"))
                    Slider(value: $settings.toolbarOverlayOpacity, in: 0.0...1.0, step: 0.05)
                    Text("\(Int(round(settings.toolbarOverlayOpacity * 100)))%")
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                        .frame(width: 40, alignment: .trailing)
                }
            }
            Toggle(L10n.tr("editor.toolbar.backForward", default: "Back/Forward Buttons"), isOn: $settings.showBackForwardButtons)
            Toggle(L10n.tr("editor.toolbar.reload", default: "Reload Button"), isOn: $settings.showReloadButton)
            Toggle(L10n.tr("editor.toolbar.zoom", default: "Zoom Buttons"), isOn: $settings.showZoomButtons)
        }
    }
}
