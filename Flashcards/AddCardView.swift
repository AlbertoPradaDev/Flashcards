//
//  AddCardView.swift
//  Flashcards
//
//  Created by Alberto Prada on 05/12/2026.
//

import SwiftUI

/// A form where the user writes a question and an answer for a new card.
/// It is shown as a sheet that slides up from the bottom of the screen.
struct AddCardView: View {
    @Environment(FlashcardStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var question = ""
    @State private var answer = ""

    /// The Save button is only enabled when both fields have text.
    private var canSave: Bool {
        !question.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !answer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Question") {
                    TextField("Write the question", text: $question, axis: .vertical)
                }
                Section("Answer") {
                    TextField("Write the answer", text: $answer, axis: .vertical)
                }
            }
            .navigationTitle("New Card")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { saveCard() }
                        .disabled(!canSave)
                }
            }
        }
    }

    /// Adds the new card to the store and closes the form.
    private func saveCard() {
        store.addCard(
            question: question.trimmingCharacters(in: .whitespacesAndNewlines),
            answer: answer.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        dismiss()
    }
}

#Preview {
    AddCardView()
        .environment(FlashcardStore())
}
