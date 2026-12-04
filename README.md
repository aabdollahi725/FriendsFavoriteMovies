# Friends Favorite Movies

A native iPhone and iPad app for keeping track of friends and their favorite movies. Built with SwiftUI and SwiftData, it combines searchable lists, editable detail screens, and local persistence.

## Features

- Create, edit, and delete friends and movies.
- Search friends by name and movies by title.
- Assign an optional favorite movie to each friend.
- Record movie titles and release dates.
- Browse separate Friends and Movies tabs with split-view navigation.
- Add records through sheets with Save and Cancel actions.
- Explore populated and empty states using SwiftUI previews.

## Technology

| Component | Implementation |
| --- | --- |
| User interface | SwiftUI |
| Local storage | SwiftData |
| Models | `Friend` and `Movie`, declared with `@Model` |
| Data access | `@Query` and the environment model context |
| Editing | `@Bindable` model properties |
| Preview data | An in-memory `ModelContainer` |
| External dependencies | None |

## Requirements

- Xcode with the iOS 27 SDK and support for the project's iOS 27 deployment target.
- An iPhone or iPad simulator running iOS 27 or later, or a compatible physical device.
- A development team configured in Xcode when running on a physical device.

The app target currently specifies **iOS 27.0** for both Debug and Release builds.

## Getting Started

1. Open `FriendsFavoriteMovies.xcodeproj` in Xcode.
2. Select the **FriendsFavoriteMovies** scheme.
3. Choose a compatible iPhone or iPad simulator.
4. Build and run with **Command-R**.

For a physical device, select your development team under **Signing & Capabilities** and use a bundle identifier available to your team.

### Using the App

1. Open the **Movies** tab and tap **Add Movie** to enter a title and release date.
2. Open the **Friends** tab and tap **Add Friend** to enter a name and choose a favorite movie, or select **None**.
3. Tap an existing record to edit its details.
4. Use the search field to filter a list, and swipe to delete a record or use **Edit**.

## Project Structure

```text
FriendsFavoriteMovies/
├── FriendsFavoriteMoviesApp.swift   # App entry point and persistent model container
├── ContentView.swift               # Friends and Movies tabs
├── Friend.swift                    # Friend model and sample records
├── Movie.swift                     # Movie model and sample records
├── SearchableFriendList.swift      # Friend search and navigation
├── SearchableMovieList.swift       # Movie search and navigation
├── FriendList.swift                # Friend queries, creation, and deletion
├── MovieList.swift                 # Movie queries, creation, and deletion
├── FriendDetail.swift              # Friend editing and favorite movie selection
├── MovieDetail.swift               # Movie editing and favorited-by list
├── SampleData.swift                # In-memory preview data
└── Assets.xcassets/                # App assets
```

## Data and Persistence

`Friend` stores a name and an optional `favoriteMovie`. `Movie` stores a title, release date, and a `favoritedBy` collection.

The app creates a SwiftData model container for both model types at launch. Records are stored locally; the project does not configure a backend or cloud synchronization.

Preview data is managed separately by `SampleData.shared`, which creates an in-memory container and inserts sample friends and movies. These samples are used by previews and do not populate the running app's persistent store.

## Development

Use Xcode's canvas to explore the `#Preview` declarations alongside the views. Several previews provide sample content, new-record forms, or empty lists.

The repository currently has no automated test target. To check changes manually, build the app and exercise creation, cancellation, editing, search, favorite movie selection, deletion, and persistence after relaunching.
