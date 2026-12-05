import SwiftUI

@main
struct MyApp: App {
    // One store for the whole app, shared with every screen
    @State private var store = FlashcardStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
