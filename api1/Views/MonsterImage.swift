//
//  MonsterImage.swift
//  api1
//
//  Created by Jason Douglas on 2/19/26.
//

import SwiftUI

struct MonsterImage: View {
    
    var imageURL: String
    
    var body: some View {
        AsyncImage(url: URL(string: imageURL)) {
            image in
            image
                .resizable()
                .scaledToFit()
        } placeholder: {
            ProgressView()
        }
    }
}

#Preview {
    MonsterImage(imageURL: "https://www.dnd5eapi.co/api/images/monsters/blink-dog.png")
}
