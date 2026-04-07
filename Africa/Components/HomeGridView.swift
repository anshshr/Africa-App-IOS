//
//  HomeGridView.swift
//  Africa
//
//  Created by Ansh on 26/02/26.
//

import SwiftUI

struct HomeGridView: View {
    var columns: [GridItem]
    var animals: [AnimalModel] = load("animals")
    var body: some View {
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(animals) { animal in
                Image(animal.image).resizable().scaledToFit().background(.clear)
                    .cornerRadius(10)
            }
        }.padding(10)
    }
}

#Preview {
    HomeGridView(columns: [
        GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()),
    ])
}
