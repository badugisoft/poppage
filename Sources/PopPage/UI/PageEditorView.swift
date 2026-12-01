import AppKit
import SwiftUI
import UniformTypeIdentifiers

struct PageEditorView: View {
    @Binding var page: PageItem
    var onDelete: () -> Void

    @ObservedObject private var l10n = LocalizationManager.shared
    @State private var isFetchingFavicon = false
    @State private var previewRefreshID = UUID()
    @State private var showDeleteConfirm = false
    @State private var dataSelection = WebsiteDataSelection()
    @State private var showClearDataConfirm = false
    @State private var isClearingData = false
    @State private var dataClearMessage: String?
    @FocusState private var isURLFieldFocused: Bool

    var body: some View {
        Form {
            Section(L10n.tr("editor.section.general", default: "Basic Info")) {
                TextField(
                    L10n.tr("editor.name.label", default: "Name"),
                    text: $page.name,
                    prompt: Text(L10n.tr("editor.name.prompt", default: "e.g. GitHub"))
                )
                TextField(
                    L10n.tr("editor.url.label", default: "URL"),
                    text: $page.urlString,
                    prompt: Text(L10n.tr("editor.url.prompt", default: "https://example.com"))
                )
                .focused($isURLFieldFocused)
                .onSubmit {
                    normalizeURL()
                }
                .onChange(of: isURLFieldFocused) { _, focused in
                    if !focused {
                        normalizeURL()
                    }
                }

                if page.normalizedURL == nil {
                    Text(L10n.tr("editor.url.invalid", default: "Enter a valid URL starting with http:// or https://."))
                        .font(.caption)
                        .foregroundStyle(.orange)
                }

                Toggle(L10n.tr("editor.enabled", default: "Show in Menu Bar"), isOn: $page.isEnabled)
            }

            Section(L10n.tr("editor.section.icon", default: "Menu Bar Icon")) {
                Picker(L10n.tr("editor.icon.style", default: "Style"), selection: $page.iconType) {
                    ForEach(IconType.allCases, id: \.self) { type in
                        Text(type.displayName).tag(type)
                    }
                }
                .pickerStyle(.segmented)

                HStack {
                    Text(L10n.tr("editor.icon.preview", default: "Preview"))
                        .foregroundStyle(.secondary)
                    Spacer()
                    IconPreview(page: page, refreshTrigger: previewRefreshID)
                }

                switch page.iconType {
                case .favicon:
                    HStack {
                        Button {
                            refreshFavicon()
                        } label: {
                            if isFetchingFavicon {
                                ProgressView()
                                    .controlSize(.small)
                            } else {
                                Text(L10n.tr("editor.icon.refreshFavicon", default: "Refresh Favicon"))
                            }
                        }
                        .disabled(isFetchingFavicon || page.normalizedURL == nil)

                        Spacer()
                    }

                case .text:
                    TextField(
                        L10n.tr("editor.icon.textLabel", default: "Display Text"),
                        text: $page.customText,
                        prompt: Text(L10n.tr("editor.icon.textPrompt", default: "Uses page name if empty"))
                    )

                case .image:
                    HStack {
                        Button(L10n.tr("editor.icon.chooseImage", default: "Choose Image…")) {
                            chooseCustomImage()
                        }
                        if page.customImageFileName != nil {
                            Button(L10n.tr("editor.icon.removeImage", default: "Remove"), role: .destructive) {
                                ImageStore.shared.removeImage(fileName: page.customImageFileName)
                                page.customImageFileName = nil
                                previewRefreshID = UUID()
                            }
                        }
                        Spacer()
                    }
                    Toggle(L10n.tr("editor.icon.template", default: "Use Template Image"), isOn: $page.imageIsTemplate)
                    Text(L10n.tr("editor.icon.templateHelp", default: "Automatically inverts icon colors for dark mode."))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            PagePopoverSection(
                settings: $page.behaviorSettings,
                savedWidth: page.savedWidth,
                savedHeight: page.savedHeight,
                onResetSavedSize: {
                    page.savedWidth = nil
                    page.savedHeight = nil
                },
                savedZoom: page.savedZoom,
                onResetSavedZoom: {
                    page.savedZoom = nil
                }
            )

            PageNavigationSection(settings: $page.behaviorSettings)

            Section(L10n.tr("editor.section.headers", default: "HTTP Headers")) {
                ForEach($page.customHeaders) { $header in
                    HStack(spacing: 8) {
                        Toggle("", isOn: $header.isEnabled)
                            .labelsHidden()
                            .toggleStyle(.checkbox)

                        TextField(
                            "",
                            text: $header.name,
                            prompt: Text(L10n.tr("editor.headers.namePrompt", default: "Header Name"))
                        )
                        .frame(minWidth: 110, idealWidth: 140)

                        TextField(
                            "",
                            text: $header.value,
                            prompt: Text(L10n.tr("editor.headers.valuePrompt", default: "Value"))
                        )

                        Button {
                            let targetID = header.id
                            page.customHeaders.removeAll { $0.id == targetID }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .foregroundStyle(.secondary)
                        }
                        .buttonStyle(.borderless)
                        .help(L10n.tr("editor.headers.removeHelp", default: "Remove Header"))
                    }
                }

                Button(L10n.tr("editor.headers.add", default: "Add Header")) {
                    page.customHeaders.append(HTTPHeader())
                }

                Text(L10n.tr("editor.headers.caption", default: "Sent on HTTP/HTTPS requests for this page. Changes apply on next load or reload."))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            PageToolbarSection(settings: $page.behaviorSettings)

            Section(L10n.tr("editor.section.websiteData", default: "Website Data")) {
                WebsiteDataSelectionToggles(selection: $dataSelection)

                HStack {
                    Button(L10n.tr("editor.websiteData.clear", default: "Clear Website Data…"), role: .destructive) {
                        showClearDataConfirm = true
                    }
                    .disabled(dataSelection.isEmpty || page.normalizedURL == nil || isClearingData)

                    if isClearingData {
                        ProgressView()
                            .controlSize(.small)
                    }
                    Spacer()
                }

                Text(L10n.tr("editor.websiteData.caption", default: "Clears selected data for this page's domain and reloads it. Shared domains may affect other pages."))
                    .font(.caption)
                    .foregroundStyle(.secondary)

                if let dataClearMessage {
                    Text(dataClearMessage)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Section {
                HStack {
                    Button(L10n.tr("editor.openPopover", default: "Open Popover")) {
                        StatusBarManager.shared.openPopover(for: page.id)
                    }
                    .disabled(!page.isEnabled || page.normalizedURL == nil)

                    Spacer()

                    Button(L10n.tr("editor.deletePage", default: "Delete Page"), role: .destructive) {
                        showDeleteConfirm = true
                    }
                }
            }
        }
        .formStyle(.grouped)
        .onChange(of: page.width) { _, _ in
            page.savedWidth = nil
            page.savedHeight = nil
        }
        .onChange(of: page.height) { _, _ in
            page.savedWidth = nil
            page.savedHeight = nil
        }
        .onChange(of: page.toolbarOverlay) { _, _ in
            page.savedWidth = nil
            page.savedHeight = nil
        }
        .onChange(of: page.defaultZoom) { _, _ in
            page.savedZoom = nil
        }
        .alert(L10n.tr("editor.deleteAlert.title", default: "Delete this page?"), isPresented: $showDeleteConfirm) {
            Button(L10n.tr("editor.deleteAlert.cancel", default: "Cancel"), role: .cancel) {}
            Button(L10n.tr("editor.deleteAlert.confirm", default: "Delete"), role: .destructive) {
                onDelete()
            }
        } message: {
            Text(L10n.format("editor.deleteAlert.message", default: "Settings and saved icon for '%@' will be deleted.", page.name))
        }
        .alert(L10n.tr("editor.websiteData.alert.title", default: "Clear Website Data?"), isPresented: $showClearDataConfirm) {
            Button(L10n.tr("editor.websiteData.alert.cancel", default: "Cancel"), role: .cancel) {}
            Button(L10n.tr("editor.websiteData.alert.confirm", default: "Clear"), role: .destructive) {
                clearWebsiteData()
            }
        } message: {
            let target = page.normalizedURL?.host ?? page.name
            Text(L10n.format("editor.websiteData.alert.message", default: "Selected website data for '%@' will be deleted and the page will reload.", target))
        }
    }

    private func normalizeURL() {
        let normalized = PageItem.normalizeURLString(page.urlString)
        if normalized != page.urlString {
            page.urlString = normalized
        }
    }

    private func refreshFavicon() {
        guard let url = page.normalizedURL else { return }
        isFetchingFavicon = true
        let pageID = page.id
        let headers = page.effectiveHTTPHeaders
        Task {
            _ = await FaviconFetcher.shared.fetchFavicon(for: url, pageID: pageID, headers: headers)
            StatusBarManager.shared.refreshFavicon(for: pageID)
            previewRefreshID = UUID()
            isFetchingFavicon = false
        }
    }

    private func clearWebsiteData() {
        guard let url = page.normalizedURL, !dataSelection.isEmpty else { return }
        isClearingData = true
        dataClearMessage = nil
        let selection = dataSelection
        let pageID = page.id
        Task {
            await WebsiteDataService.clearData(for: url, selection: selection)
            StatusBarManager.shared.reload(for: pageID)
            isClearingData = false
            dataClearMessage = L10n.tr("websiteData.cleared", default: "Selected website data cleared.")
        }
    }

    private func chooseCustomImage() {
        let panel = NSOpenPanel()
        panel.canChooseFiles = true
        panel.canChooseDirectories = false
        panel.allowsMultipleSelection = false
        panel.allowedContentTypes = [.png, .jpeg, .icns, .pdf]

        if panel.runModal() == .OK, let url = panel.url {
            if let savedName = ImageStore.shared.saveCustomImage(from: url, pageID: page.id) {
                page.customImageFileName = savedName
                previewRefreshID = UUID()
            }
        }
    }
}
