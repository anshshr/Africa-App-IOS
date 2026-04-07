//
//  AnimalHeaderView.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import SwiftUI

struct AnimalHeaderView: View {
    var HeaderDesc: String
    var HeaderImage: String
    var body: some View {
        HStack {
            Image(systemName: HeaderImage).resizable()
                .scaledToFit()
                .foregroundStyle(.accent).frame(width: 30)
            Text(HeaderDesc).font(
                .title2.bold().weight(.heavy)
            )
        }
    }
}
