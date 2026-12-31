import SwiftUI

/// Fills the screen while there is no content: a symbol, a title, a line of text and a button.
/// Apps choose the alignment and the spacing of the four, to match the screens around it.
public struct EmptyStateView: View {
    private let title: String
    private let message: String
    private let systemImage: String
    private let actionTitle: String
    private let alignment: HorizontalAlignment
    private let spacing: CGFloat
    private let action: () -> Void

    public init(
        title: String,
        message: String,
        systemImage: String,
        actionTitle: String,
        alignment: HorizontalAlignment = .center,
        spacing: CGFloat = 12,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.message = message
        self.systemImage = systemImage
        self.actionTitle = actionTitle
        self.alignment = alignment
        self.spacing = spacing
        self.action = action
    }

    public var body: some View {
        VStack(alignment: alignment, spacing: spacing) {
            Image(systemName: systemImage)
                .font(.largeTitle)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
            Text(title)
                .font(.title2.bold())
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Button(actionTitle, action: action)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
