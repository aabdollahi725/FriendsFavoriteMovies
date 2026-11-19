//
//  FriendDetail.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmadreza on 8/28/1405 AP.
//

import SwiftUI

struct FriendDetail: View {

    @Bindable var friend: Friend

    var body: some View {
        Form {
            TextField("Name", text: $friend.name)
                .autocorrectionDisabled()
        }
        .navigationTitle("Friend")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        FriendDetail(friend: SampleData.shared.friend)
    }
}
