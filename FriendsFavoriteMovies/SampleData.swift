/*
Abstract:
A shared object that sets up a temporary database preloaded with sample data.
*/

import Foundation
import SwiftData

/// A helper class used exclusively for Xcode previews and testing — it does not affect the real app data.
@MainActor
class SampleData {
    /// The single shared instance of `SampleData`.
    static let shared = SampleData()

    /// The database container holding the sample friends and movies.
    let modelContainer: ModelContainer

    var friend: Friend {
        Friend.sampleData.first!
    }

    var movie: Movie {
        Movie.sampleData.first!
    }

    /// A shortcut for accessing the database so data can be read and written.
    var context: ModelContext {
        modelContainer.mainContext
    }

    /// Sets up the sample database and fills it with sample friends and movies.
    private init() {
        let schema = Schema([
            Friend.self,
            Movie.self,
        ])
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: true
        )

        // Initializes model container, inserts sample data to the context, and attempts to save it.
        do {
            modelContainer = try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )

            insertSampleData()

            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }

    /// Inserts all sample friends and movies into the database context.
    private func insertSampleData() {
        for friend in Friend.sampleData {
            context.insert(friend)
        }

        for movie in Movie.sampleData {
            context.insert(movie)
        }
    }
}
