//
//  VideoListComponent.swift
//  Africa
//
//  Created by Ansh on 26/02/26.
//

import SwiftUI

struct VideoListComponent: View {
    var video: VideoModel
    var body: some View {
        HStack(spacing: 10) {
            // image

            Image("video-\(video.id)").resizable().scaledToFit().background()
                .cornerRadius(
                    10
                ).frame(width: 100).overlay {
                    Image(systemName: "play.circle").resizable().scaledToFit()
                        .frame(width: 35).foregroundColor(.white)
                }

            // name and rhe headline
            VStack(alignment: .leading, spacing: 5) {
                Text(video.name).font(.title3.weight(.heavy))
                    .foregroundStyle(.accent)

                Text(video.headline).font(
                    .caption.weight(.heavy)
                )
                .foregroundStyle(.black.opacity(0.5))
                .multilineTextAlignment(.leading).lineLimit(2)

            }
        }
    }
}

#Preview {
    VideoListComponent(
        video: VideoModel(
            id: "cheetah",
            name: "Cheetah",
            headline: "Cheetah walking in the savannah"
        )
    )
}
