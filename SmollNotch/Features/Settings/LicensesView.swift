import SwiftUI

/// License texts of the open source packages in the app, which have to ship with it.
struct LicensesView: View {
    @Environment(\.dismiss) private var dismiss

    private static let paragraphs: [String] = {
        guard let url = Bundle.main.url(forResource: "Lizenzen", withExtension: "txt"),
              let text = try? String(contentsOf: url, encoding: .utf8) else { return [] }
        return text.components(separatedBy: "\n\n")
    }()

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 10) {
                ForEach(Array(Self.paragraphs.enumerated()), id: \.offset) { _, paragraph in
                    if paragraph == "———" {
                        Divider().padding(.vertical, 8)
                    } else {
                        // The license texts are English and must not be translated.
                        Text(verbatim: paragraph)
                    }
                }
            }
            .font(.footnote)
            .textSelection(.enabled)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            HStack {
                Spacer()
                Button("Fertig") { dismiss() }.keyboardShortcut(.defaultAction)
            }
            .padding()
            .background(.bar)
        }
        .frame(width: 460, height: 420)
    }
}
