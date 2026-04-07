//
//  CoverImage.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import Foundation

struct CoverImageModel: Codable, Identifiable {
    let id: Int
    let name: String

    init(id: Int, name: String) {
        self.id = id
        self.name = name
    }
}
