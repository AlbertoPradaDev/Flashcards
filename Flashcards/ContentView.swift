import SwiftUI

/// Shows every flashcard in a list. The user can add a card with the
/// + button, swipe a card to delete it, and open the study screen.
struct ContentView: View {
    @Environment(FlashcardStore.self) private var store
    @State private var isShowingAddCard = false

    var body: some View {
        NavigationStack {
            Group {
                if store.cards.isEmpty {
                    ContentUnavailableView(
                        "No Cards",
                        systemImage: "rectangle.stack",
                        description: Text("Tap + to add your first card.")
                    )
                } else {
                    cardList
                }
            }
            .navigationTitle("Flashcards")
            .toolbar {
                Button("Add Card", systemImage: "plus") {
                    isShowingAddCard = true
                }
            }
            .sheet(isPresented: $isShowingAddCard) {
                AddCardView()
                    .environment(store)
            }
        }
    }

    /// The list with the Study button at the top and all the cards below.
    private var cardList: some View {
        List {
            Section {
                NavigationLink {
                    StudyView()
                } label: {
                    Label("Study \(store.cards.count) cards", systemImage: "graduationcap")
                        .font(.headline)
                }
            }

            Section("My Cards") {
                ForEach(store.cards) { card in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(card.question)
                            .font(.headline)
                        Text(card.answer)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .onDelete { offsets in
                    store.deleteCards(at: offsets)
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(FlashcardStore())
}
