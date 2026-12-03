//
//  SearchableMovieList.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmadreza on 9/11/1405 AP.
//

import SwiftUI

struct SearchableMovieList: View {
    @State private var searchedText: String = ""
    var body: some View {
        NavigationSplitView {
            MovieList(searchedText: searchedText)
                .searchable(text: $searchedText)

        } detail: {
            Text("Select a movie")
                .navigationTitle("Movie")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SearchableMovieList()
}
