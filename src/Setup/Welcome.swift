import AVFoundation
import AVKit
import Combine
import SwiftUI

// MARK: - Welcome hero

struct WelcomeHero: View {
    private let subtitle = "Close tabs, open links, quit Dock apps, close Mission Control windows, and delete Calendar events with a three-finger tap."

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

/// Owns the looping player so view updates do not restart playback.
final class DemoVideoController: ObservableObject {
    let player = AVQueuePlayer()
    let hasVideo: Bool
    private var looper: AVPlayerLooper?

    init() {
        if let url = Bundle.main.url(forResource: "demo", withExtension: "mp4") {
            looper = AVPlayerLooper(player: player, templateItem: AVPlayerItem(url: url))
            hasVideo = true
        } else {
            hasVideo = false
        }
        player.isMuted = true
    }

    func play() {
        guard hasVideo else { return }
        player.play()
    }

    func pause() {
        player.pause()
    }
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

                Text("25 sec")
                    .font(SetupFont.secondary)
                    .foregroundStyle(.secondary)

                Button {
                    FullscreenVideoWindowController.shared.present(player: controller.player)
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
                VideoPlayer(player: controller.player)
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
            if !reduceMotion {
                controller.play()
            }
        }
        .onDisappear {
            controller.pause()
        }
    }
}
