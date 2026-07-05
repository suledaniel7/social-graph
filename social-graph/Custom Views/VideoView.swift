//
//  VideoView.swift
//  social-graph
//
//  Created by Daniel Sule on 7/5/26.
//

import SwiftUI
import AVKit

//NavigationStack {
//    ScrollView(.vertical, showsIndicators: false) {
//        LazyVStack(spacing: 0) {
//            ForEach(videoManager.videos) { post in
//                ZStack {
//                    CustomVideoPlayer(player: videoManager.currentPlayer ?? AVPlayer())
//                        .aspectRatio(contentMode: .fill)
//                        .onTapGesture {
//                            videoManager.togglePlayBack()
//                        }
//                        .onAppear{
//                            if let link = post.videoFiles.first?.link, let url = URL(string: link) {
//                                videoManager.playVideo(for: post.id, url: url)
//                            }
//                        }
//                        .onDisappear{
//                            if(videoManager.activeVideoID == post.id){
//                                videoManager.currentPlayer?.pause()
//                                videoManager.activeVideoID = nil
//                            }
//                        }
//                }
//                .containerRelativeFrame([.horizontal, .vertical])
//                .id(post.id)
//            }
//        }
//        .scrollTargetLayout()
//    }
//    .scrollPosition(id: $scrolledID)
//    .onChange(of: scrolledID, { oldValue, newValue in
//            if let newID = newValue,
//               let post = videoManager.videos.first(where: {$0.id == newID}),
//               let link = post.videoFiles.first?.link,
//               let url = URL(string: link){
//                videoManager.playVideo(for: newID, url: url)
//            }
//    })
//    .scrollTargetBehavior(.paging)
//    .scrollContentBackground(.hidden)
//    .ignoresSafeArea()
//}

struct VideoView: View {
    @StateObject private var videoManager = VideoManager()
    @State private var scrolledID: Int?
    @State private var player = AVPlayer()
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 0){
                    ForEach(Array(videoManager.videos.enumerated()), id: \.element.id) { index, post in
                        CustomVideoPlayer(player: videoManager.currentPlayer)
                            .id(post.id)
                            .containerRelativeFrame([.horizontal, .vertical])
                            .onTapGesture {
                                videoManager.togglePlayBack()
                            }
                            .onAppear {
                                checkAndLoadMore(at: index)
                            }
                    }
                }
                .scrollTargetLayout()
            }
            .scrollPosition(id: $scrolledID)
            .onChange(of: scrolledID, { _, newValue in
                handlePlayback(for: newValue)
            })
            .task (id: videoManager.videos.count) {
                if videoManager.currentPlayer == nil, let firstVideo = videoManager.videos.first {
                    if let link = firstVideo.videoFiles.first?.link, let url = URL(string: link) {
                        videoManager.playVideo(for: firstVideo.id, url: url)
                        scrolledID = firstVideo.id
                    }
                }
            }
            .scrollTargetBehavior(.paging)
            .scrollContentBackground(.hidden)
            .ignoresSafeArea()
        }
    }
    
    private func handlePlayback(for id: Int?) {
        if let newID = id,
           let post = videoManager.videos.first(where: { $0.id == newID }),
           let link = post.videoFiles.first?.link,
           let url = URL(string: link) {
            videoManager.playVideo(for: newID, url: url)
        }
    }
    
    private func checkAndLoadMore(at index: Int) {
        if index == videoManager.videos.count - 5 {
            Task {
                await videoManager.retrieveVideos()
            }
        }
    }
}

#Preview {
    VideoView()
}
