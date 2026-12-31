import SwiftUI

/// A short message that floats over the live screen. It moves nothing, lets touches through to what is
/// below, and goes away by itself after two seconds.
struct ToastView: ViewModifier {
    @Binding var message: String?

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) {
                if let message {
                    Text(message)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.regularMaterial, in: .capsule)
                        .padding(.bottom, 24)
                        .allowsHitTesting(false)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.default, value: message)
            .task(id: message) {
                guard let text = message else { return }
                AccessibilityNotification.Announcement(text).post()
                try? await Task.sleep(for: .seconds(2))
                if !Task.isCancelled { message = nil }
            }
    }
}

extension View {
    /// Shows the message until it goes away by itself, which sets it back to nil.
    func toast(message: Binding<String?>) -> some View {
        modifier(ToastView(message: message))
    }
}
