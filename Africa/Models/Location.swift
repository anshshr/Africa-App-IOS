struct LocationModel: Codable, Identifiable {

    var id: String
    var name: String
    var image: String
    var latitude: Double
    var longitude: Double

    init(
        id: String,
        name: String,
        image: String,
        latitude: Double,
        longitude: Double
    ) {
        self.id = id
        self.name = name
        self.image = image
        self.latitude = latitude
        self.longitude = longitude
    }
}
