//
//  MovieDetail.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmadreza on 8/28/1405 AP.
//

import SwiftUI

struct MovieDetail: View {
    @Bindable var movie: Movie

    var body: some View {
        Form {
            TextField("Movie title", text: $movie.title)
                .navigationTitle("Movie")
                .navigationBarTitleDisplayMode(.inline)
            
            DatePicker("Release date", selection: $movie.releaseDate,displayedComponents: .date)
            
        }
    }
}

#Preview {
    NavigationStack {
        MovieDetail(movie: SampleData.shared.movie)
    }
}
