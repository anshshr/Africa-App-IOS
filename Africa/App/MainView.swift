//
//  MainView.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        TabView {
            ContentView().tabItem {
                Image(systemName: "square.grid.2x2")
                Text("Home")
            }

            VideoListView().tabItem {
                Image(systemName: "play.rectangle")
                Text("Video")
            }

            MapView().tabItem {
                Image(systemName: "map")
                Text("Map")
            }
            GalleryView().tabItem {
                Image(systemName: "photo")
                Text("Gallery")
            }

        }
    }
}

#Preview {
    MainView()
}
