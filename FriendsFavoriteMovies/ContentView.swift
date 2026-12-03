/*
Abstract:
The main screen of the app, which organizes navigation into Friends and Movies tabs.
*/

import SwiftUI

/// The root view of the app, containing tabs for browsing friends and movies.
struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Friends", systemImage: "person.and.person") {
                SearchableFriendList()
            }

            Tab("Movies", systemImage: "film.stack") {
                SearchableMovieList()
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(SampleData.shared.modelContainer)
}
