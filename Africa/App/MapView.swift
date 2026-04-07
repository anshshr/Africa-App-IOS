import MapKit
import SwiftUI

struct MapView: View {
    var locations: [LocationModel] = load("locations")

    @State private var region: MKCoordinateRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 0, longitude: 0),
        span: MKCoordinateSpan(latitudeDelta: 70, longitudeDelta: 70)
    )

    var body: some View {

        Map(
            coordinateRegion: $region,
            annotationItems: locations,
            annotationContent: { location in
                // cando the things ionthis way as well coinsidered as old style
                //                    MapPin(
                //                        coordinate: CLLocationCoordinate2D(
                //                            latitude: location.latitude,
                //                            longitude: location.longitude
                //                        ),
                //                        tint: .yellow
                //                    )

                // 2nd way as map marker
                //                    MapMarker(
                //                        coordinate: CLLocationCoordinate2D(
                //                            latitude: location.latitude,
                //                            longitude: location.longitude
                //                        ),
                //                        tint: .accent
                //                    )
                //3rd as map annotation gives you the right for the complete modification
                MapAnnotation(
                    coordinate: CLLocationCoordinate2D(
                        latitude: location.latitude,
                        longitude: location.longitude
                    )
                ) {
                    Image(location.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50)
                        .clipShape(Circle())
                        .overlay(
                            Circle().stroke(Color.accentColor, lineWidth: 3)

                        )
                }

            }
        ).overlay(alignment: .topLeading) {

            HStack(alignment: .top, spacing: 10, ) {
                Image("compass").resizable().scaledToFit().padding(10)
                    .frame(
                        width: 60
                    )
                VStack(alignment: .leading) {
                    HStack {
                        Text("Latitude")
                        Spacer()
                        Text("\(region.center.latitude)")
                    }
                    Divider()

                    HStack {
                        Text("longitude")
                        Spacer()
                        Text("\(region.center.longitude)")
                    }
                }
            }.padding(.vertical, 12).padding(.horizontal, 16).background(
                Color.black.opacity(0.5).cornerRadius(8)
            ).padding(.horizontal, 15)

        }
    }
}

#Preview {
    MapView()
}
