//
//  SearchableFriendList.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmadreza on 9/12/1405 AP.
//

import SwiftUI

struct SearchableFriendList: View {
    @State private var searchedText: String = ""

    var body: some View {
        NavigationSplitView {
            FriendList(searchedText: searchedText)
                .searchable(text: $searchedText)
        } detail: {
            Text("Select a friend")
                .navigationTitle("Friend")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SearchableFriendList()
}
