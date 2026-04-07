//
//  InsetMapView.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import MapKit
import SwiftUI

struct InsetMapView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(
            latitude: 6.600286,
            longitude: 16.4377599
        ),
        span: MKCoordinateSpan(latitudeDelta: 60.0, longitudeDelta: 60.0)
    )
    var body: some View {
        Map(position: .constant(.region(region)))
            .frame(maxWidth: .infinity, minHeight: 300, maxHeight: 300)
            .cornerRadius(10)
    }
}

#Preview {
    InsetMapView()
}
