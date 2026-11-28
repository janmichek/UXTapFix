import AppKit
import Combine
import SwiftUI
import WebKit

// MARK: - Welcome hero

struct WelcomeHero: View {
    private let subtitle = "Enhance 3 fingers tap and middle click controls with a new functions."

    var body: some View {
        HStack(spacing: 14) {
            Image(nsImage: NSApp.applicationIconImage)
                .resizable()
                .interpolation(.high)
                .frame(width: SetupStyle.iconSize, height: SetupStyle.iconSize)
                .shadow(color: .black.opacity(0.16), radius: 5, y: 2)

            VStack(alignment: .leading, spacing: 3) {
                Text("UXTapFix")
                    .font(SetupFont.hero)
                    .tracking(-0.3)

                Text(subtitle)
                    .font(SetupFont.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: SetupStyle.cardCornerRadius, style: .continuous)
                .fill(SetupColors.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: SetupStyle.cardCornerRadius, style: .continuous)
                .strokeBorder(SetupColors.border, lineWidth: 1)
        )
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("UXTapFix. \(subtitle)"))
    }
}

// MARK: - Demo video

/// Owns the looping demo player so view updates do not restart playback.
final class DemoVideoController: NSObject, ObservableObject, WKNavigationDelegate {
    let hasVideo: Bool
    let webView: WKWebView?
    private weak var homeView: NSView?
    private var wantsPlayback = false

    override init() {
        guard
            Bundle.main.url(forResource: "demo", withExtension: "webm") != nil,
            let htmlURL = Bundle.main.url(forResource: "demo", withExtension: "html")
        else {
            hasVideo = false
            webView = nil
            super.init()
            return
        }

        let configuration = WKWebViewConfiguration()
        configuration.mediaTypesRequiringUserActionForPlayback = []
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.allowsMagnification = false
        webView.allowsLinkPreview = false
        webView.underPageBackgroundColor = .black

        self.webView = webView
        hasVideo = true
        super.init()

        webView.navigationDelegate = self
        webView.loadFileURL(htmlURL, allowingReadAccessTo: htmlURL.deletingLastPathComponent())
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if wantsPlayback {
            play()
        } else {
            pause()
        }
    }

    func attach(to container: NSView) {
        homeView = container
        guard let webView else { return }
        webView.removeFromSuperview()
        webView.frame = container.bounds
        webView.autoresizingMask = [.width, .height]
        container.addSubview(webView)
    }

    func restoreToHome() {
        guard let webView, let homeView else { return }
        webView.removeFromSuperview()
        webView.frame = homeView.bounds
        webView.autoresizingMask = [.width, .height]
        homeView.addSubview(webView)
    }

    func enterFullscreen() {
        guard hasVideo, let webView else { return }
        webView.evaluateJavaScript("demoVideo.paused") { [weak self] result, _ in
            guard let self else { return }
            let wasPlaying = !((result as? Bool) ?? false)
            DispatchQueue.main.async {
                FullscreenVideoWindowController.shared.present(
                    controller: self,
                    wasPlaying: wasPlaying
                )
            }
        }
    }

    func play() {
        wantsPlayback = true
        webView?.evaluateJavaScript("demoPlay()")
    }

    func pause() {
        wantsPlayback = false
        webView?.evaluateJavaScript("demoPause()")
    }
}

private struct DemoVideoView: NSViewRepresentable {
    let controller: DemoVideoController

    func makeNSView(context: Context) -> NSView {
        let container = NSView()
        container.wantsLayer = true
        container.layer?.backgroundColor = NSColor.black.cgColor
        controller.attach(to: container)
        return container
    }

    func updateNSView(_ nsView: NSView, context: Context) {}
}

struct DemoVideoCard: View {
    @StateObject private var controller = DemoVideoController()
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "play.rectangle.fill")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(SetupColors.accent)

                Text("See it in action")
                    .font(SetupFont.headline)

                Spacer(minLength: 0)

                Button {
                    controller.enterFullscreen()
                } label: {
                    Label("Fullscreen", systemImage: "arrow.up.left.and.arrow.down.right")
                        .font(SetupFont.secondary)
                }
                .buttonStyle(.borderless)
                .disabled(!controller.hasVideo)
                .help("Play the demo fullscreen")
                .accessibilityLabel("Play the demo fullscreen")
            }

            if controller.hasVideo {
                DemoVideoView(controller: controller)
                    .frame(width: 560, height: 315)
                    .background(Color.black)
                    .clipShape(
                        RoundedRectangle(cornerRadius: SetupStyle.innerCornerRadius, style: .continuous)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: SetupStyle.innerCornerRadius, style: .continuous)
                            .strokeBorder(SetupColors.subtleBorder, lineWidth: 1)
                    )
                    .accessibilityLabel("UXTapFix demo video with captions")
                    .help("A captioned tour of every gesture. Use the player controls to pause or go full screen.")
                    .frame(maxWidth: .infinity)
            } else {
                HStack(spacing: 10) {
                    Image(systemName: "video.slash")
                    Text("The demo video is missing from this build.")
                }
                .font(SetupFont.body)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, minHeight: 120)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: SetupStyle.cardCornerRadius, style: .continuous)
                .fill(SetupColors.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: SetupStyle.cardCornerRadius, style: .continuous)
                .strokeBorder(SetupColors.border, lineWidth: 1)
        )
        .onAppear {
            if reduceMotion {
                controller.pause()
            } else {
                controller.play()
            }
        }
        .onDisappear {
            controller.pause()
        }
    }
}
