/*
Abstract:
Displays a navigable list of all movies stored in the app.
*/

import SwiftUI
import SwiftData

/// A view for displaying a list of movies. Users can tap a movie to
/// view or edit its details, swipe to delete, or tap the Add button
/// to create a new movie.
struct MovieList: View {
    /// The list of movies loaded from the database, sorted alphabetically by title.
    @Query(sort: \Movie.title) private var movies: [Movie]

    /// Provides access to the database so records can be added or removed.
    @Environment(\.modelContext) private var context

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(movies) { movie in
                    NavigationLink(movie.title) {
                        MovieDetail(movie: movie)
                           
                    }
                }
            }
            .navigationTitle("Movies")
        } detail: {
            Text("Select a movie")
                .navigationTitle("Movie")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    MovieList()
        .modelContainer(SampleData.shared.modelContainer)
}
