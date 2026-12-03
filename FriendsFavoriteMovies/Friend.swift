/*
Abstract:
The model type for the friends that can be saved in the app.
*/

import Foundation
import SwiftData

/// A person whose favorite movies can be stored and tracked in the app.
@Model
class Friend {
    /// The friend's display name.
    var name: String

    var favoriteMovie: Movie?

    /// Creates a new friend with the given name.
    ///
    /// - Parameter name: The name of the friend.
    init(name: String, favoriteMovie: Movie? = nil) {
        self.name = name
        self.favoriteMovie = favoriteMovie
    }

    /// An array of premade friends used to populate previews and tests.
    static let sampleData = [
        Friend(name: "Elena", favoriteMovie: Movie.sampleData[1]),
        Friend(name: "Graham", favoriteMovie: Movie.sampleData[0]),
        Friend(name: "Mayuri", favoriteMovie: Movie.sampleData[3]),
        Friend(name: "Rich", favoriteMovie: Movie.sampleData[4]),
        Friend(name: "Rody"),
    ]
}
