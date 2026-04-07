//
//  VideoListView.swift
//  Africa
//
//  Created by Ansh on 25/02/26.
//

import SwiftUI

struct VideoListView: View {
    var videos: [VideoModel] = load("videos")
    var body: some View {
        NavigationStack {
            List {
                ForEach(videos.shuffled()) { video in
                    NavigationLink(destination: VideoPLayerView(video: video), )
                    {
                        VideoListComponent(video: video)
                    }
                }
            }.navigationBarTitle("Videos", displayMode: .inline)
        }
    }
}

#Preview {
    VideoListView()
}
