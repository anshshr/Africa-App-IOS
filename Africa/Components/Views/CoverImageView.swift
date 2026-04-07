//
//  CoverImageView.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import SwiftUI

struct CoverImageView: View {
    var coverImages: [CoverImageModel] = load("covers")
    var body: some View {
        TabView {
            ForEach(coverImages.shuffled()) { image in
                Image(image.name).resizable().scaledToFit()
            }
        }.tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .frame(width: .infinity, height: 300)
    }
}

#Preview {
    CoverImageView()
}
