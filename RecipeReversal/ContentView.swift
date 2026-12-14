import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Nothing scanned yet",
                systemImage: "barcode.viewfinder",
                description: Text("Scanning is not built yet.")
            )
            .navigationTitle("Recipe Reversal")
        }
    }
}

#Preview {
    ContentView()
}
