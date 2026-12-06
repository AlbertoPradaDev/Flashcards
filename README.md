# Overview

As a software engineer, I want to learn how to build mobile apps that are simple, useful, and nice to use. In this project, I practiced creating an iPhone app with more than one screen, making it interactive, and saving data on the phone.

Flashcards is an iPhone app that helps people study. Each card has a question on the front and an answer on the back. The app has two main screens:

* **Card list:** shows all the cards. You can add a new card with the + button and delete a card by swiping it to the left.
* **Study screen:** shows one card at a time. Tap the card to flip it and see the answer. Then choose "I knew it" or "I didn't know" to go to the next card. You can also go back, or shuffle the cards to study them in a different order. At the end, the app shows your score.

The app saves the cards on the phone, so they are still there after you close the app.

To run the app:

1. Open `Flashcards.xcodeproj` in Xcode.
2. Choose an iPhone simulator at the top of the window.
3. Press the Run button (or Cmd + R).

My purpose for creating this app was to practice the main parts of iOS development with SwiftUI: building screens, moving between them with navigation, responding to the user, and saving data. I also wanted to create something I can use to study for my own classes.

[Software Demo Video](https://youtu.be/VsSFj_AjOCI)

# Development Environment

I used these tools to develop the app:

* Xcode
* The iPhone simulator that comes with Xcode
* Git and GitHub

I wrote the app in Swift, using the SwiftUI framework to build the screens. I did not use any external libraries. I only used Apple's frameworks:

* **SwiftUI:** to build the screens, the navigation, and the card flip animation.
* **Foundation:** to save and load the cards as a JSON file on the phone.

The code is divided into six files:

* `Flashcard.swift`: the model for one card (question and answer).
* `FlashcardStore.swift`: keeps the list of cards and saves it on the phone.
* `ContentView.swift`: the first screen, with the list of cards.
* `AddCardView.swift`: the form to create a new card.
* `StudyView.swift`: the second screen, where you study the cards.
* `MyApp.swift`: starts the app and shares the cards with all the screens.

# Useful Websites

* [Apple – SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui)
* [Apple – NavigationStack Documentation](https://developer.apple.com/documentation/swiftui/navigationstack)
* [Apple – Observation Documentation](https://developer.apple.com/documentation/observation)
* [Apple – Codable Documentation](https://developer.apple.com/documentation/swift/codable)
* [Hacking with Swift – 100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui)

# Future Work

* Let the user edit a card after it is created.
* Organize the cards into decks, for example one deck for each subject.
* Save the study results to show progress over time.
* Add images to the cards.
* Sync the cards between devices with iCloud.