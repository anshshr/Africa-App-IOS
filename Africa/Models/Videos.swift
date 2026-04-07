struct VideoModel: Codable, Identifiable {
    let id: String
    let name: String
    let headline: String

    init(id: String, name: String, headline: String) {
        self.id = id
        self.name = name
        self.headline = headline
    }
}
