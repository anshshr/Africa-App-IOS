//
//  VideoPLayerView.swift
//  Africa
//
//  Created by Ansh on 26/02/26.
//

import AVKit
import SwiftUI

struct VideoPLayerView: View {
    @State private var player: AVPlayer = AVPlayer()
    var video: VideoModel
    var body: some View {
        VStack {

            VideoPlayer(player: player).onAppear {
                player.play()

            }.onDisappear {
                player.pause()
            }
        }.onAppear {
            if let url = Bundle.main.url(
                forResource: video.id,
                withExtension: ".mp4"
            ) {
                player = AVPlayer(url: url)
            }
        }
    }
}

#Preview {
    VideoPLayerView(
        video: VideoModel(
            id: "cheetah",
            name: "Cheetah",
            headline: "Cheetah walking in the savannah"
        )
    )
}
