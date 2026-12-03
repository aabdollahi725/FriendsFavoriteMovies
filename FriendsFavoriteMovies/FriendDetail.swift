//
//  FriendDetail.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmadreza on 8/28/1405 AP.
//

import SwiftData
import SwiftUI

struct FriendDetail: View {

    @Bindable var friend: Friend
    @Query private var movies: [Movie]
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let isNew: Bool

    init(friend: Friend, isNew: Bool = false) {
        self.friend = friend
        self.isNew = isNew
    }

    var body: some View {
        Form {
            TextField("Name", text: $friend.name)
                .autocorrectionDisabled()

            Picker("Favorite Movie", selection: $friend.favoriteMovie) {
                Text("None")
                    .tag(nil as Movie?)
                ForEach(movies) { movie in
                    Text(movie.title)
                        .tag(movie)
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
                        context.delete(friend)
                    }
                }
            }
        }
        .navigationTitle(isNew ? "New Friend" : "Friend")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        FriendDetail(friend: SampleData.shared.friend)
            .modelContainer(SampleData.shared.modelContainer)
    }
}

#Preview("New Friend") {
    NavigationStack {
        FriendDetail(friend: SampleData.shared.friend, isNew: true)
            .modelContainer(SampleData.shared.modelContainer)
    }
}
