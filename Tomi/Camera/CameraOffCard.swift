import SwiftUI
import UIKit

/// The camera is off: how to turn it on in Settings. Choosing a photo and typing stay below it.
struct CameraOffCard: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        ShowCard {
            VStack(alignment: .leading, spacing: ShowSize.gap) {
                Text(.scanCameraOffTitle).textStyle(.cardTitle)
                Text(.scanCameraOffMessage).textStyle(.showText)
                Button(action: openSettings) { Text(.scanCameraOffSettings).frame(maxWidth: .infinity) }
                    .buttonStyle(ShowPrimaryButtonStyle())
                    .accessibilityIdentifier("scan-camera-settings")
            }
        }
    }

    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            openURL(url)
        }
    }
}
