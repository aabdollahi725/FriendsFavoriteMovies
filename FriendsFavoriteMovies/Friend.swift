/*
Abstract:
The model type for the friends that can be saved in the app.
*/

import Foundation
import SwiftData

/// A person whose favorite movies can be stored and tracked in the app.
@Model
class Friend {
    /// The friend's display name.
    var name: String

    /// Creates a new friend with the given name.
    ///
    /// - Parameter name: The name of the friend.
    init(name: String) {
        self.name = name
    }

    /// An array of premade friends used to populate previews and tests.
    static let sampleData = [
        Friend(name: "Elena"),
        Friend(name: "Graham"),
        Friend(name: "Mayuri"),
        Friend(name: "Rich"),
        Friend(name: "Rody"),
    ]
}
