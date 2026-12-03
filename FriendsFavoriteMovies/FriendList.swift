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

    @State private var newFriend: Friend?
    
    init(searchedText:String="") {
        let predicate=#Predicate<Friend>{friend in
            searchedText.isEmpty || friend.name.localizedStandardContains(searchedText)
        }
        _friends=Query(filter: predicate,sort: \Friend.name)
    }

    var body: some View {
            Group {
                if !friends.isEmpty {
                    List {
                        ForEach(friends) { friend in
                            NavigationLink(friend.name) {
                                FriendDetail(friend: friend)
                            }
                        }
                        .onDelete { indexes in
                            deleteFriend(indexes: indexes)
                        }
                    }
                } else {
                    ContentUnavailableView(
                        "No Friends",
                        systemImage: "person.and.person"
                    )
                }
            }
            .toolbar {
                ToolbarItem {
                    Button("Add Friend", systemImage: "plus") {
                        addFriend()
                    }
                }
                ToolbarItem {
                    EditButton()
                }
            }
            .sheet(item: $newFriend) { newFriend in
                NavigationStack {
                    FriendDetail(friend: newFriend, isNew: true)
                }
                .interactiveDismissDisabled()
            }
            .navigationTitle("Friends")
    }

    private func deleteFriend(indexes: IndexSet) {
        for index in indexes {
            context.delete(friends[index])
        }
    }

    private func addFriend() {
        let newFriend = Friend(name: "")
        context.insert(newFriend)
        self.newFriend = newFriend
    }
}

#Preview {
    FriendList()
        .modelContainer(SampleData.shared.modelContainer)
}

#Preview("Searched") {
    FriendList(searchedText: "Elena")
        .modelContainer(SampleData.shared.modelContainer)
}

#Preview("Empty State") {
    FriendList()
        .modelContainer(for: Friend.self, inMemory: true)
}
