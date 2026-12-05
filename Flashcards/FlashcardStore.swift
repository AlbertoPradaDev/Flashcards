//
//  FlashcardStore.swift
//  Flashcards
//
//  Created by Alberto Prada on 05/12/2026.
//

import SwiftUI

/// Holds all the flashcards of the app.
/// @Observable tells SwiftUI to update the screens when the cards change.
@Observable
class FlashcardStore {
    var cards: [Flashcard] = []

    /// The file on the phone where the cards are saved.
    @ObservationIgnored
    private let fileURL = URL.documentsDirectory.appending(path: "flashcards.json")

    /// Example cards shown the first time the app is opened.
    static let sampleCards = [
        Flashcard(question: "What does SwiftUI use to build a screen?", answer: "Views"),
        Flashcard(question: "Which keyword creates a constant in Swift?", answer: "let"),
        Flashcard(question: "Which keyword creates a variable in Swift?", answer: "var"),
    ]

    /// Loads the saved cards as soon as the store is created.
    init() {
        load()
    }

    /// Adds a new card to the end of the list and saves the change.
    func addCard(question: String, answer: String) {
        let newCard = Flashcard(question: question, answer: answer)
        cards.append(newCard)
        save()
    }

    /// Removes the cards at the given positions (used by swipe to delete)
    /// and saves the change.
    func deleteCards(at offsets: IndexSet) {
        cards.remove(atOffsets: offsets)
        save()
    }

    /// Reads the cards from the JSON file. If there is no file yet
    /// (the first time the app opens), it uses the sample cards.
    private func load() {
        do {
            let data = try Data(contentsOf: fileURL)
            cards = try JSONDecoder().decode([Flashcard].self, from: data)
        } catch {
            cards = FlashcardStore.sampleCards
        }
    }

    /// Writes all the cards to the JSON file, so they are still there
    /// after the app is closed.
    private func save() {
        do {
            let data = try JSONEncoder().encode(cards)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("Could not save the cards: \(error.localizedDescription)")
        }
    }
}
