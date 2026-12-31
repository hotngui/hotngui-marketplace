// Proves the answer key: what EmptyStateView does, done by Apple's view. It builds for iOS 17 and not for iOS 16.
import SwiftUI

struct AppleEmptyView: View {
    let title: String
    let message: String
    let systemImage: String
    let actionTitle: String
    let action: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label(title, systemImage: systemImage)
        } description: {
            Text(message)
        } actions: {
            Button(actionTitle, action: action)
        }
    }
}
