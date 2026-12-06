import Foundation

enum IconType: String, Codable, CaseIterable, Hashable {
    case favicon
    case text
    case image

    var displayName: String {
        switch self {
        case .favicon: return L10n.tr("iconType.favicon", default: "Favicon")
        case .text: return L10n.tr("iconType.text", default: "Text")
        case .image: return L10n.tr("iconType.image", default: "Image")
        }
    }
}

enum NavigationPolicy: String, Codable, CaseIterable, Hashable {
    case block
    case openExternal
    case inPlace

    var displayName: String {
        switch self {
        case .block: return L10n.tr("navigationPolicy.block", default: "Do Not Navigate")
        case .openExternal: return L10n.tr("navigationPolicy.openExternal", default: "Open in External Browser")
        case .inPlace: return L10n.tr("navigationPolicy.inPlace", default: "Navigate in Popover")
        }
    }
}

enum AutoReloadInterval: String, Codable, CaseIterable, Hashable {
    case never
    case always
    case minutes5
    case minutes10
    case minutes30
    case hours1
    case hours2
    case hours3
    case hours6
    case hours24

    var timeInterval: TimeInterval? {
        switch self {
        case .never: return nil
        case .always: return 0
        case .minutes5: return 300
        case .minutes10: return 600
        case .minutes30: return 1800
        case .hours1: return 3600
        case .hours2: return 7200
        case .hours3: return 10800
        case .hours6: return 21600
        case .hours24: return 86400
        }
    }

    var displayName: String {
        switch self {
        case .never: return L10n.tr("autoReload.never", default: "Off")
        case .always: return L10n.tr("autoReload.always", default: "Always")
        case .minutes5: return L10n.tr("autoReload.minutes5", default: "After 5 minutes")
        case .minutes10: return L10n.tr("autoReload.minutes10", default: "After 10 minutes")
        case .minutes30: return L10n.tr("autoReload.minutes30", default: "After 30 minutes")
        case .hours1: return L10n.tr("autoReload.hours1", default: "After 1 hour")
        case .hours2: return L10n.tr("autoReload.hours2", default: "After 2 hours")
        case .hours3: return L10n.tr("autoReload.hours3", default: "After 3 hours")
        case .hours6: return L10n.tr("autoReload.hours6", default: "After 6 hours")
        case .hours24: return L10n.tr("autoReload.hours24", default: "After 1 day")
        }
    }
}

struct HTTPHeader: Codable, Identifiable, Hashable {
    var id: UUID
    var name: String
    var value: String
    var isEnabled: Bool

    init(
        id: UUID = UUID(),
        name: String = "",
        value: String = "",
        isEnabled: Bool = true
    ) {
        self.id = id
        self.name = name
        self.value = value
        self.isEnabled = isEnabled
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        name = try container.decodeIfPresent(String.self, forKey: .name) ?? ""
        value = try container.decodeIfPresent(String.self, forKey: .value) ?? ""
        isEnabled = try container.decodeIfPresent(Bool.self, forKey: .isEnabled) ?? true
    }
}

struct PageItem: Codable, Identifiable, Hashable {
    var id: UUID
    var name: String
    var urlString: String
    var isEnabled: Bool

    var iconType: IconType
    var customText: String
    var customImageFileName: String?
    var imageIsTemplate: Bool

    var allowNewWindows: Bool
    var navigationPolicy: NavigationPolicy
    var keepNavigatedPage: Bool
    var autoReloadOnOpen: AutoReloadInterval
    var customHeaders: [HTTPHeader]

    var width: Double
    var height: Double
    var resizable: Bool
    var rememberSize: Bool
    var savedWidth: Double?
    var savedHeight: Double?

    var toolbarOverlay: Bool
    var toolbarOverlayOpacity: Double
    var showZoomButtons: Bool
    var showReloadButton: Bool
    var showBackForwardButtons: Bool

    var defaultZoom: Double
    var rememberZoom: Bool
    var savedZoom: Double?

    var closeOnFocusLoss: Bool
    var animated: Bool
    var enableKeyboardShortcuts: Bool

    init(
        id: UUID = UUID(),
        name: String = L10n.tr("page.defaultName", default: "New Page"),
        urlString: String = "https://",
        isEnabled: Bool = true,
        iconType: IconType = .favicon,
        customText: String = "",
        customImageFileName: String? = nil,
        imageIsTemplate: Bool = false,
        allowNewWindows: Bool = true,
        navigationPolicy: NavigationPolicy = .inPlace,
        keepNavigatedPage: Bool = false,
        autoReloadOnOpen: AutoReloadInterval = .never,
        customHeaders: [HTTPHeader] = [],
        width: Double = 360,
        height: Double = 480,
        resizable: Bool = true,
        rememberSize: Bool = false,
        savedWidth: Double? = nil,
        savedHeight: Double? = nil,
        toolbarOverlay: Bool = true,
        toolbarOverlayOpacity: Double = 0.5,
        showZoomButtons: Bool = true,
        showReloadButton: Bool = true,
        showBackForwardButtons: Bool = true,
        defaultZoom: Double = 1.0,
        rememberZoom: Bool = false,
        savedZoom: Double? = nil,
        closeOnFocusLoss: Bool = true,
        animated: Bool = true,
        enableKeyboardShortcuts: Bool = true
    ) {
        self.id = id
        self.name = name
        self.urlString = urlString
        self.isEnabled = isEnabled
        self.iconType = iconType
        self.customText = customText
        self.customImageFileName = customImageFileName
        self.imageIsTemplate = imageIsTemplate
        self.allowNewWindows = allowNewWindows
        self.navigationPolicy = navigationPolicy
        self.keepNavigatedPage = keepNavigatedPage
        self.autoReloadOnOpen = autoReloadOnOpen
        self.customHeaders = customHeaders
        self.width = width
        self.height = height
        self.resizable = resizable
        self.rememberSize = rememberSize
        self.savedWidth = savedWidth
        self.savedHeight = savedHeight
        self.toolbarOverlay = toolbarOverlay
        self.toolbarOverlayOpacity = toolbarOverlayOpacity
        self.showZoomButtons = showZoomButtons
        self.showReloadButton = showReloadButton
        self.showBackForwardButtons = showBackForwardButtons
        self.defaultZoom = defaultZoom
        self.rememberZoom = rememberZoom
        self.savedZoom = savedZoom
        self.closeOnFocusLoss = closeOnFocusLoss
        self.animated = animated
        self.enableKeyboardShortcuts = enableKeyboardShortcuts
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        name = try container.decodeIfPresent(String.self, forKey: .name) ?? L10n.tr("page.defaultName", default: "New Page")
        urlString = try container.decodeIfPresent(String.self, forKey: .urlString) ?? "https://"
        isEnabled = try container.decodeIfPresent(Bool.self, forKey: .isEnabled) ?? true

        iconType = try container.decodeIfPresent(IconType.self, forKey: .iconType) ?? .favicon
        customText = try container.decodeIfPresent(String.self, forKey: .customText) ?? ""
        customImageFileName = try container.decodeIfPresent(String.self, forKey: .customImageFileName)
        imageIsTemplate = try container.decodeIfPresent(Bool.self, forKey: .imageIsTemplate) ?? false

        allowNewWindows = try container.decodeIfPresent(Bool.self, forKey: .allowNewWindows) ?? true
        navigationPolicy = try container.decodeIfPresent(NavigationPolicy.self, forKey: .navigationPolicy) ?? .inPlace
        keepNavigatedPage = try container.decodeIfPresent(Bool.self, forKey: .keepNavigatedPage) ?? false
        autoReloadOnOpen = try container.decodeIfPresent(AutoReloadInterval.self, forKey: .autoReloadOnOpen) ?? .never
        customHeaders = try container.decodeIfPresent([HTTPHeader].self, forKey: .customHeaders) ?? []

        width = try container.decodeIfPresent(Double.self, forKey: .width) ?? 360
        height = try container.decodeIfPresent(Double.self, forKey: .height) ?? 480
        resizable = try container.decodeIfPresent(Bool.self, forKey: .resizable) ?? true
        rememberSize = try container.decodeIfPresent(Bool.self, forKey: .rememberSize) ?? false
        savedWidth = try container.decodeIfPresent(Double.self, forKey: .savedWidth)
        savedHeight = try container.decodeIfPresent(Double.self, forKey: .savedHeight)

        toolbarOverlay = try container.decodeIfPresent(Bool.self, forKey: .toolbarOverlay) ?? true
        toolbarOverlayOpacity = try container.decodeIfPresent(Double.self, forKey: .toolbarOverlayOpacity) ?? 0.5
        showZoomButtons = try container.decodeIfPresent(Bool.self, forKey: .showZoomButtons) ?? true
        showReloadButton = try container.decodeIfPresent(Bool.self, forKey: .showReloadButton) ?? true
        showBackForwardButtons = try container.decodeIfPresent(Bool.self, forKey: .showBackForwardButtons) ?? true

        defaultZoom = try container.decodeIfPresent(Double.self, forKey: .defaultZoom) ?? 1.0
        rememberZoom = try container.decodeIfPresent(Bool.self, forKey: .rememberZoom) ?? false
        savedZoom = try container.decodeIfPresent(Double.self, forKey: .savedZoom)

        closeOnFocusLoss = try container.decodeIfPresent(Bool.self, forKey: .closeOnFocusLoss) ?? true
        animated = try container.decodeIfPresent(Bool.self, forKey: .animated) ?? true
        enableKeyboardShortcuts = try container.decodeIfPresent(Bool.self, forKey: .enableKeyboardShortcuts) ?? true
    }

    init(defaults: PageDefaults) {
        self.init(
            allowNewWindows: defaults.allowNewWindows,
            navigationPolicy: defaults.navigationPolicy,
            keepNavigatedPage: defaults.keepNavigatedPage,
            autoReloadOnOpen: defaults.autoReloadOnOpen,
            width: defaults.width,
            height: defaults.height,
            resizable: defaults.resizable,
            rememberSize: defaults.rememberSize,
            toolbarOverlay: defaults.toolbarOverlay,
            toolbarOverlayOpacity: defaults.toolbarOverlayOpacity,
            showZoomButtons: defaults.showZoomButtons,
            showReloadButton: defaults.showReloadButton,
            showBackForwardButtons: defaults.showBackForwardButtons,
            defaultZoom: defaults.defaultZoom,
            rememberZoom: defaults.rememberZoom,
            closeOnFocusLoss: defaults.closeOnFocusLoss,
            animated: defaults.animated,
            enableKeyboardShortcuts: defaults.enableKeyboardShortcuts
        )
    }

    var behaviorSettings: PageDefaults {
        get {
            PageDefaults(
                allowNewWindows: allowNewWindows,
                navigationPolicy: navigationPolicy,
                keepNavigatedPage: keepNavigatedPage,
                autoReloadOnOpen: autoReloadOnOpen,
                width: width,
                height: height,
                resizable: resizable,
                rememberSize: rememberSize,
                toolbarOverlay: toolbarOverlay,
                toolbarOverlayOpacity: toolbarOverlayOpacity,
                showZoomButtons: showZoomButtons,
                showReloadButton: showReloadButton,
                showBackForwardButtons: showBackForwardButtons,
                defaultZoom: defaultZoom,
                rememberZoom: rememberZoom,
                closeOnFocusLoss: closeOnFocusLoss,
                animated: animated,
                enableKeyboardShortcuts: enableKeyboardShortcuts
            )
        }
        set {
            allowNewWindows = newValue.allowNewWindows
            navigationPolicy = newValue.navigationPolicy
            keepNavigatedPage = newValue.keepNavigatedPage
            autoReloadOnOpen = newValue.autoReloadOnOpen
            width = newValue.width
            height = newValue.height
            resizable = newValue.resizable
            rememberSize = newValue.rememberSize
            toolbarOverlay = newValue.toolbarOverlay
            toolbarOverlayOpacity = newValue.toolbarOverlayOpacity
            showZoomButtons = newValue.showZoomButtons
            showReloadButton = newValue.showReloadButton
            showBackForwardButtons = newValue.showBackForwardButtons
            defaultZoom = newValue.defaultZoom
            rememberZoom = newValue.rememberZoom
            closeOnFocusLoss = newValue.closeOnFocusLoss
            animated = newValue.animated
            enableKeyboardShortcuts = newValue.enableKeyboardShortcuts
        }
    }

    var effectiveHTTPHeaders: [(name: String, value: String)] {
        customHeaders.compactMap { header in
            guard header.isEnabled else { return nil }
            let trimmedName = header.name.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmedName.isEmpty else { return nil }
            return (trimmedName, header.value)
        }
    }

    var customUserAgentHeader: String? {
        effectiveHTTPHeaders.last { $0.name.caseInsensitiveCompare("user-agent") == .orderedSame }?.value
    }

    func makeURLRequest(for url: URL) -> URLRequest {
        var request = URLRequest(url: url)
        if let scheme = url.scheme?.lowercased(), scheme == "http" || scheme == "https" {
            for header in effectiveHTTPHeaders {
                request.setValue(header.value, forHTTPHeaderField: header.name)
            }
        }
        return request
    }

    var effectiveSize: (Double, Double) {
        if rememberSize, let savedWidth, let savedHeight {
            return (savedWidth, savedHeight)
        }
        return (width, height)
    }

    var effectiveZoom: Double {
        if rememberZoom, let savedZoom {
            return savedZoom
        }
        return defaultZoom
    }

    var normalizedURL: URL? {
        let trimmed = Self.normalizeURLString(urlString)
        guard !trimmed.isEmpty, trimmed != "https://", trimmed != "http://" else {
            return nil
        }
        guard let url = URL(string: trimmed),
              let scheme = url.scheme?.lowercased(),
              scheme == "http" || scheme == "https",
              let host = url.host, !host.isEmpty else {
            return nil
        }
        return url
    }

    static func normalizeURLString(_ raw: String) -> String {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return "" }
        if trimmed.contains("://") {
            return trimmed
        }
        return "https://\(trimmed)"
    }
}
