//
//  MovieDetail.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmadreza on 8/28/1405 AP.
//

import SwiftUI

struct MovieDetail: View {
    @Bindable var movie: Movie
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let isNew: Bool

    init(movie: Movie, isNew: Bool = false) {
        self.movie = movie
        self.isNew = isNew
    }

    var body: some View {
        Form {
            TextField("Movie title", text: $movie.title)

            DatePicker(
                "Release date",
                selection: $movie.releaseDate,
                displayedComponents: .date
            )

            if !movie.favoritedBy.isEmpty {
                Section("Favorited By") {
                    ForEach(movie.favoritedBy) { friend in
                        Text(friend.name)
                    }
                }
            }
        }
        .toolbar {
            if isNew {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", systemImage: "checkmark") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark") {
                        dismiss()
                        context.delete(movie)
                    }
                }

            }
        }
        .navigationTitle(isNew ? "New Movie" : "Movie")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        MovieDetail(movie: SampleData.shared.movie)
    }
}

#Preview {
    NavigationStack {
        MovieDetail(movie: SampleData.shared.movie, isNew: true)
    }
}
