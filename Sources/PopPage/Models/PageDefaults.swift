import Foundation
import SwiftUI

struct PageDefaults: Codable, Equatable, Hashable {
    var allowNewWindows: Bool
    var navigationPolicy: NavigationPolicy
    var keepNavigatedPage: Bool
    var autoReloadOnOpen: AutoReloadInterval

    var width: Double
    var height: Double
    var resizable: Bool
    var rememberSize: Bool

    var toolbarOverlay: Bool
    var toolbarOverlayOpacity: Double
    var showZoomButtons: Bool
    var showReloadButton: Bool
    var showBackForwardButtons: Bool

    var defaultZoom: Double
    var rememberZoom: Bool

    var closeOnFocusLoss: Bool
    var animated: Bool
    var enableKeyboardShortcuts: Bool

    init(
        allowNewWindows: Bool = true,
        navigationPolicy: NavigationPolicy = .inPlace,
        keepNavigatedPage: Bool = false,
        autoReloadOnOpen: AutoReloadInterval = .never,
        width: Double = 360,
        height: Double = 480,
        resizable: Bool = true,
        rememberSize: Bool = false,
        toolbarOverlay: Bool = true,
        toolbarOverlayOpacity: Double = 0.5,
        showZoomButtons: Bool = true,
        showReloadButton: Bool = true,
        showBackForwardButtons: Bool = true,
        defaultZoom: Double = 1.0,
        rememberZoom: Bool = false,
        closeOnFocusLoss: Bool = true,
        animated: Bool = true,
        enableKeyboardShortcuts: Bool = true
    ) {
        self.allowNewWindows = allowNewWindows
        self.navigationPolicy = navigationPolicy
        self.keepNavigatedPage = keepNavigatedPage
        self.autoReloadOnOpen = autoReloadOnOpen
        self.width = width
        self.height = height
        self.resizable = resizable
        self.rememberSize = rememberSize
        self.toolbarOverlay = toolbarOverlay
        self.toolbarOverlayOpacity = toolbarOverlayOpacity
        self.showZoomButtons = showZoomButtons
        self.showReloadButton = showReloadButton
        self.showBackForwardButtons = showBackForwardButtons
        self.defaultZoom = defaultZoom
        self.rememberZoom = rememberZoom
        self.closeOnFocusLoss = closeOnFocusLoss
        self.animated = animated
        self.enableKeyboardShortcuts = enableKeyboardShortcuts
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        allowNewWindows = try container.decodeIfPresent(Bool.self, forKey: .allowNewWindows) ?? true
        navigationPolicy = try container.decodeIfPresent(NavigationPolicy.self, forKey: .navigationPolicy) ?? .inPlace
        keepNavigatedPage = try container.decodeIfPresent(Bool.self, forKey: .keepNavigatedPage) ?? false
        autoReloadOnOpen = try container.decodeIfPresent(AutoReloadInterval.self, forKey: .autoReloadOnOpen) ?? .never

        width = try container.decodeIfPresent(Double.self, forKey: .width) ?? 360
        height = try container.decodeIfPresent(Double.self, forKey: .height) ?? 480
        resizable = try container.decodeIfPresent(Bool.self, forKey: .resizable) ?? true
        rememberSize = try container.decodeIfPresent(Bool.self, forKey: .rememberSize) ?? false

        toolbarOverlay = try container.decodeIfPresent(Bool.self, forKey: .toolbarOverlay) ?? true
        toolbarOverlayOpacity = try container.decodeIfPresent(Double.self, forKey: .toolbarOverlayOpacity) ?? 0.5
        showZoomButtons = try container.decodeIfPresent(Bool.self, forKey: .showZoomButtons) ?? true
        showReloadButton = try container.decodeIfPresent(Bool.self, forKey: .showReloadButton) ?? true
        showBackForwardButtons = try container.decodeIfPresent(Bool.self, forKey: .showBackForwardButtons) ?? true

        defaultZoom = try container.decodeIfPresent(Double.self, forKey: .defaultZoom) ?? 1.0
        rememberZoom = try container.decodeIfPresent(Bool.self, forKey: .rememberZoom) ?? false

        closeOnFocusLoss = try container.decodeIfPresent(Bool.self, forKey: .closeOnFocusLoss) ?? true
        animated = try container.decodeIfPresent(Bool.self, forKey: .animated) ?? true
        enableKeyboardShortcuts = try container.decodeIfPresent(Bool.self, forKey: .enableKeyboardShortcuts) ?? true
    }
}

@MainActor
final class PageDefaultsStore: ObservableObject {
    static let shared = PageDefaultsStore()
    private static let storageKey = "pageDefaults"

    @Published var defaults: PageDefaults {
        didSet {
            if !isLoading {
                save()
            }
        }
    }

    private var isLoading = false

    private init() {
        isLoading = true
        if let data = UserDefaults.standard.data(forKey: Self.storageKey),
           let decoded = try? JSONDecoder().decode(PageDefaults.self, from: data) {
            self.defaults = decoded
        } else {
            self.defaults = PageDefaults()
        }
        isLoading = false
    }

    func resetToFactoryDefaults() {
        defaults = PageDefaults()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(defaults) {
            UserDefaults.standard.set(data, forKey: Self.storageKey)
        }
    }
}
