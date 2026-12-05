//
//  StudyView.swift
//  Flashcards
//
//  Created by Alberto Prada on 05/12/2026.
//

import SwiftUI

/// Shows one card at a time. The user taps the card to flip it,
/// says if they knew the answer, and sees their score at the end.
struct StudyView: View {
    @Environment(FlashcardStore.self) private var store

    @State private var deck: [Flashcard] = []
    @State private var currentIndex = 0
    @State private var isShowingAnswer = false
    @State private var isFinished = false
    // Saves if the user knew each card (card id -> true or false)
    @State private var results: [UUID: Bool] = [:]

    var body: some View {
        VStack(spacing: 24) {
            if isFinished {
                resultsView
            } else if let card = currentCard {
                Text("Card \(currentIndex + 1) of \(deck.count)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                cardView(for: card)

                answerButtons

                HStack {
                    Button("Previous", systemImage: "chevron.left") {
                        goToPreviousCard()
                    }
                    .disabled(currentIndex == 0)

                    Spacer()

                    Button("Next", systemImage: "chevron.right") {
                        goToNextCard()
                    }
                }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Study")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            Button("Shuffle", systemImage: "shuffle") {
                startSession(shuffled: true)
            }
        }
        .onAppear {
            startSession(shuffled: false)
        }
    }

    /// The card that is on the screen now, or nil if the deck is empty.
    private var currentCard: Flashcard? {
        deck.indices.contains(currentIndex) ? deck[currentIndex] : nil
    }

    /// Draws the card. Tapping it flips it with a 3D animation
    /// to show the answer or the question.
    private func cardView(for card: Flashcard) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(isShowingAnswer ? Color.green.opacity(0.15) : Color.blue.opacity(0.15))

            VStack(spacing: 12) {
                Text(isShowingAnswer ? "ANSWER" : "QUESTION")
                    .font(.caption)
                    .bold()
                    .foregroundStyle(.secondary)
                Text(isShowingAnswer ? card.answer : card.question)
                    .font(.title2)
                    .multilineTextAlignment(.center)
            }
            .padding()
            // Turn the text back, so it is not shown like a mirror
            .rotation3DEffect(.degrees(isShowingAnswer ? 180 : 0), axis: (x: 0, y: 1, z: 0))
        }
        .frame(maxWidth: .infinity)
        .frame(height: 300)
        .rotation3DEffect(.degrees(isShowingAnswer ? 180 : 0), axis: (x: 0, y: 1, z: 0))
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.4)) {
                isShowingAnswer.toggle()
            }
        }
    }

    /// Shows the "I knew it" buttons only after the answer is visible.
    @ViewBuilder
    private var answerButtons: some View {
        if isShowingAnswer {
            HStack(spacing: 16) {
                Button {
                    answer(knewIt: false)
                } label: {
                    Label("I didn't know", systemImage: "xmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.red)

                Button {
                    answer(knewIt: true)
                } label: {
                    Label("I knew it", systemImage: "checkmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
            }
        } else {
            Text("Tap the card to see the answer")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
    }

    /// The final screen with the score and buttons to study again.
    private var resultsView: some View {
        let knownCount = results.values.filter { $0 }.count
        return VStack(spacing: 16) {
            Image(systemName: "star.fill")
                .font(.system(size: 60))
                .foregroundStyle(.yellow)
            Text("Session complete!")
                .font(.title)
                .bold()
            Text("You knew \(knownCount) of \(deck.count) cards.")
                .font(.title3)
            Button("Study Again") {
                startSession(shuffled: false)
            }
            .buttonStyle(.borderedProminent)
            Button("Shuffle and Study Again") {
                startSession(shuffled: true)
            }
            .buttonStyle(.bordered)
        }
        .padding(.top, 40)
    }

    /// Saves if the user knew the current card and moves to the next one.
    private func answer(knewIt: Bool) {
        guard let card = currentCard else { return }
        results[card.id] = knewIt
        goToNextCard()
    }

    /// Moves to the next card, or shows the results after the last card.
    private func goToNextCard() {
        if currentIndex < deck.count - 1 {
            currentIndex += 1
            isShowingAnswer = false
        } else {
            isFinished = true
        }
    }

    /// Moves back to the previous card, if there is one.
    private func goToPreviousCard() {
        if currentIndex > 0 {
            currentIndex -= 1
            isShowingAnswer = false
        }
    }

    /// Starts a new study session, in the normal or in a random order.
    private func startSession(shuffled: Bool) {
        deck = shuffled ? store.cards.shuffled() : store.cards
        currentIndex = 0
        isShowingAnswer = false
        isFinished = false
        results = [:]
    }
}

#Preview {
    NavigationStack {
        StudyView()
            .environment(FlashcardStore())
    }
}
