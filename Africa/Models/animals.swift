//
//  animals.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import Foundation

struct AnimalModel: Codable, Identifiable {
    let id: String
    let name: String
    let headline: String
    let description: String
    let link: String
    let image: String
    let gallery: [String]
    let fact: [String]

    init(
        id: String,
        name: String,
        headline: String,
        description: String,
        link: String,
        image: String,
        gallery: [String],
        fact: [String]
    ) {
        self.id = id
        self.name = name
        self.headline = headline
        self.description = description
        self.link = link
        self.image = image
        self.gallery = gallery
        self.fact = fact
    }
}
