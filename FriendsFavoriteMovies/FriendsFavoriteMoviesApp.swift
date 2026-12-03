import SwiftUI

/// The entry point for the FriendsFavoriteMovies app.
@main
struct FriendsFavoriteMoviesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Friend.self, Movie.self])
        }
    }
}
