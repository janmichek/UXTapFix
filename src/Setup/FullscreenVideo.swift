import AppKit
import WebKit

/// Presents the Setup demo in a native fullscreen window. The inline view and
/// the fullscreen window share the same `WKWebView`, so playback continues
/// without restarting.
final class FullscreenVideoWindowController: NSObject, NSWindowDelegate {
    static let shared = FullscreenVideoWindowController()

    private var window: NSWindow?
    private weak var controller: DemoVideoController?
    private var wasPlaying = false
    private var isClosing = false
    private var hasEnteredFullScreen = false

    func present(controller: DemoVideoController, wasPlaying: Bool) {
        if let window {
            window.makeKeyAndOrderFront(nil)
            return
        }

        guard let webView = controller.webView else { return }

        self.controller = controller
        self.wasPlaying = wasPlaying

        let screen = NSApp.keyWindow?.screen ?? NSScreen.main
        let frame = screen?.visibleFrame ?? NSRect(x: 0, y: 0, width: 1280, height: 720)
        let window = NSWindow(
            contentRect: frame,
            styleMask: [.titled, .closable, .resizable, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        window.title = "UXTapFix Demo"
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.isReleasedWhenClosed = false
        window.backgroundColor = .black
        window.collectionBehavior = [.fullScreenPrimary]
        window.delegate = self

        let container = NSView(frame: frame)
        container.wantsLayer = true
        container.layer?.backgroundColor = NSColor.black.cgColor

        webView.removeFromSuperview()
        webView.frame = container.bounds
        webView.autoresizingMask = [.width, .height]
        container.addSubview(webView)
        window.contentView = container

        self.window = window
        isClosing = false
        hasEnteredFullScreen = false

        NSApp.activate(ignoringOtherApps: true)
        window.makeKeyAndOrderFront(nil)
        // Give the window a beat to become visible before starting the system
        // fullscreen transition; requesting it too early can be ignored.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self, weak window] in
            guard let self, let window, self.window === window else { return }
            window.toggleFullScreen(nil)
        }
        controller.play()
    }

    func windowWillClose(_ notification: Notification) {
        finish()
    }

    func windowDidEnterFullScreen(_ notification: Notification) {
        hasEnteredFullScreen = true
    }

    func windowDidExitFullScreen(_ notification: Notification) {
        // Leaving fullscreen returns to the Setup window instead of leaving a
        // floating player behind.
        if hasEnteredFullScreen {
            window?.close()
        }
    }

    private func finish() {
        guard !isClosing else { return }
        isClosing = true

        if let controller {
            controller.restoreToHome()
            if wasPlaying {
                controller.play()
            } else {
                controller.pause()
            }
        }

        window = nil
        controller = nil
    }
}
