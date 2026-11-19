/*
Abstract:
Displays a navigable list of all friends stored in the app.
*/

import SwiftData
import SwiftUI

/// A view for displaying a list of friends. Users can tap a friend to
/// view or edit their details, swipe to delete, or tap the Add button
/// to create a new friend.
struct FriendList: View {
    /// The list of friends loaded from the database, sorted alphabetically by name.
    @Query(sort: \Friend.name) private var friends: [Friend]

    /// Provides access to the database so records can be added or removed.
    @Environment(\.modelContext) private var context

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(friends) { friend in
                    NavigationLink(friend.name) {
                        FriendDetail(friend: friend)
                    }
                }
            }
            .navigationTitle("Friends")
        } detail: {
            Text("Select a friend")
                .navigationTitle("Friend")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    FriendList()
        .modelContainer(SampleData.shared.modelContainer)
}
