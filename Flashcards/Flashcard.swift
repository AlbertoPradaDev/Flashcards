//
//  Flashcard.swift
//  Flashcards
//
//  Created by Alberto Prada on 05/12/2026.
//

import Foundation

/// One study card with a question on the front and the answer on the back.
/// Identifiable lets SwiftUI tell the cards apart in a list.
/// Codable lets the app save the cards to a JSON file.
struct Flashcard: Identifiable, Codable {
    var id = UUID()
    var question: String
    var answer: String
}
