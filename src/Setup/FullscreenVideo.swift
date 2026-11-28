import AppKit
import AVFoundation
import AVKit

/// Presents the Setup demo in a native fullscreen window. The inline player and
/// the fullscreen player share the same `AVPlayer`, so playback position and
/// looping continue across the transition.
final class FullscreenVideoWindowController: NSObject, NSWindowDelegate {
    static let shared = FullscreenVideoWindowController()

    private var window: NSWindow?
    private var playerView: AVPlayerView?
    private weak var player: AVPlayer?
    private var wasPlaying = false
    private var wasMuted = true
    private var isClosing = false
    private var hasEnteredFullScreen = false

    func present(player: AVPlayer) {
        if let window {
            window.makeKeyAndOrderFront(nil)
            return
        }

        self.player = player
        wasPlaying = player.rate != 0
        wasMuted = player.isMuted

        let view = AVPlayerView()
        view.player = player
        view.controlsStyle = .inline
        view.videoGravity = .resizeAspect
        view.showsFullScreenToggleButton = false
        view.translatesAutoresizingMaskIntoConstraints = false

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
        container.addSubview(view)
        NSLayoutConstraint.activate([
            view.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            view.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            view.topAnchor.constraint(equalTo: container.topAnchor),
            view.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])
        window.contentView = container

        self.window = window
        playerView = view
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
        player.play()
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

        if let player {
            player.isMuted = wasMuted
            if wasPlaying {
                player.play()
            } else {
                player.pause()
            }
        }

        window = nil
        playerView = nil
        player = nil
    }
}
