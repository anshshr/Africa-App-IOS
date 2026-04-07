//
//  AnimalListView.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import SwiftUI

struct AnimalListView: View {
    var animals: [AnimalModel] = load("animals")
    var body: some View {

        NavigationStack {
            ScrollView {
                ForEach(animals.shuffled()) { animal in
                    NavigationLink(destination: AnimalDescView(animal: animal))
                    {
                        HStack {

                            //image
                            Image(animal.image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 80)
                                .clipped()
                                .clipShape(RoundedRectangle(cornerRadius: 10))

                            // title and the desc image
                            VStack(alignment: .leading, spacing: 5) {
                                Text(animal.name).font(.title3.weight(.heavy))
                                    .foregroundStyle(.accent)

                                Text(animal.headline).font(
                                    .caption.weight(.heavy)
                                )
                                .foregroundStyle(.black.opacity(0.5))
                                .multilineTextAlignment(.leading).lineLimit(2)

                            }

                            Divider()

                        }.listRowInsets(
                            EdgeInsets(
                                top: 0,
                                leading: 0,
                                bottom: 0,
                                trailing: 0
                            )
                        ).padding(.horizontal, 15)
                    }
                }
            }

        }

    }
}

#Preview {
    AnimalListView()
}
