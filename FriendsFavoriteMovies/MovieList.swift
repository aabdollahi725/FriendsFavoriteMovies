/*
Abstract:
Displays a navigable list of all movies stored in the app.
*/

import SwiftData
import SwiftUI

/// A view for displaying a list of movies. Users can tap a movie to
/// view or edit its details, swipe to delete, or tap the Add button
/// to create a new movie.
struct MovieList: View {
    /// The list of movies loaded from the database, sorted alphabetically by title.
    @Query(sort: \Movie.title) private var movies: [Movie]

    /// Provides access to the database so records can be added or removed.
    @Environment(\.modelContext) private var context

    @State private var newMovie: Movie?

    init(searchedText: String) {
        let predicate = #Predicate<Movie> { movie in
            searchedText.isEmpty
                || movie.title.localizedStandardContains(searchedText)
        }
        _movies = Query(filter:predicate,sort: \Movie.title)
    }

    var body: some View {
            Group {
                if movies.isEmpty {
                    ContentUnavailableView(
                        "No Movie",
                        systemImage: "film.stack"
                    )
                } else {
                    List {
                        ForEach(movies) { movie in
                            NavigationLink(movie.title) {
                                MovieDetail(movie: movie)
                            }
                        }
                        .onDelete { indexes in
                            deleteMovie(indexes: indexes)
                        }
                    }
                }
            }
            .sheet(item: $newMovie) { newMovie in
                NavigationStack {
                    MovieDetail(movie: newMovie, isNew: true)
                }
                .interactiveDismissDisabled()
            }
            .toolbar {
                ToolbarItem {
                    Button("Add Movie", systemImage: "plus") {
                        addMovie()
                    }
                }
                ToolbarItem {
                    EditButton()
                }
            }
            .navigationTitle("Movies")
    }

    private func deleteMovie(indexes: IndexSet) {
        for index in indexes {
            context.delete(movies[index])
        }
    }

    private func addMovie() {
        let newMovie = Movie(title: "", releaseDate: .now)
        self.newMovie = newMovie
        context.insert(newMovie)
    }
}

#Preview {
    MovieList(searchedText: "")
        .modelContainer(SampleData.shared.modelContainer)
}

#Preview("Empty State") {
    MovieList(searchedText: "")
        .modelContainer(for: Movie.self, inMemory: true)
}
