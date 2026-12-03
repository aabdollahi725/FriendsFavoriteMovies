/*
Abstract:
The model type for the movies that can be saved in the app.
*/

import Foundation
import SwiftData

/// A movie that can be stored and associated with a friend.
@Model
class Movie {
    /// The title of the movie.
    var title: String

    /// The date the movie was released.
    var releaseDate: Date

    var favoritedBy = [Friend]()

    /// Creates a new movie with the given title and release date.
    ///
    /// - Parameters:
    ///   - title: The title of the movie.
    ///   - releaseDate: The date the movie was released.
    init(title: String, releaseDate: Date) {
        self.title = title
        self.releaseDate = releaseDate
    }

    /// An array of premade movies used to populate previews and tests.
    static let sampleData = [
        Movie(
            title: "Amusing Space Traveler 3",
            releaseDate: Date(timeIntervalSinceReferenceDate: -402_000_000)
        ),
        Movie(
            title: "Difficult Cat",
            releaseDate: Date(timeIntervalSinceReferenceDate: -20_000_000)
        ),
        Movie(
            title: "Electrifying Trek",
            releaseDate: Date(timeIntervalSinceReferenceDate: 300_000_000)
        ),
        Movie(
            title: "Reckless Train Ride 2",
            releaseDate: Date(timeIntervalSinceReferenceDate: 120_000_000)
        ),
        Movie(
            title: "The Last Venture",
            releaseDate: Date(timeIntervalSinceReferenceDate: 550_000_000)
        ),
        Movie(
            title: "Glamorous Neighbor",
            releaseDate: Date(timeIntervalSinceReferenceDate: -1_700_000_000)
        ),
    ]
}
