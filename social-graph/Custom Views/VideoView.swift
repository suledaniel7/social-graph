//
//  VideoView.swift
//  social-graph
//
//  Created by Daniel Sule on 7/5/26.
//

import SwiftUI
import AVKit

struct VideoView: View {
    @StateObject private var videoManager = VideoManager()
    @State private var scrolledID: Int?
    @State private var player = AVPlayer()
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 0){
                    ForEach(Array(videoManager.videos.enumerated()), id: \.element.id) { index, post in
                        ZStack(alignment: .bottomTrailing){
                            CustomVideoPlayer(player: videoManager.currentPlayer)
                                .id(post.id)
                                .containerRelativeFrame([.horizontal, .vertical])
                                .onTapGesture {
                                    videoManager.togglePlayBack()
                                }
                                .onAppear {
                                    checkAndLoadMore(at: index)
                                }
                            if case .loading = videoManager.loadingState {
                                ProgressView("Buffering...")
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                                    .background(.black.opacity(0.3))
                            }
                            if case .error(let error) = videoManager.loadingState {
                                VStack{
                                    Text("Error: \(error.localizedDescription)")
                                        .foregroundColor(.white)
                                        .padding()
                                    Button("Retry"){
                                        if let url = URL(string: post.videoFiles.first?.link ?? ""){
                                            videoManager.retry(video: post, url: url)
                                        }
                                    }
                                    .buttonStyle(.borderedProminent)
                                    
                                }
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(.black.opacity(0.7))
                            }
                            VStack(alignment: .leading, spacing: 8){
                                NavigationLink(destination: ProfileView(videos: videoManager.videos)){
                                    Text(post.user.name)
                                        .font(.headline)
                                        .foregroundColor(.white)
                                }
                                Text("This is a test caption")
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(.black.opacity(0.4))
                            .clipShape(UnevenRoundedRectangle(cornerRadii: .init(bottomTrailing: 15, topTrailing: 15)))
                            .padding(.bottom, 50)
                            
                            VStack(spacing: 20) {
                                Button(action: { videoManager.toggleLike(for: post) }) {
                                    Image(systemName: post.isLiked(in: videoManager) ? "heart.fill" : "heart")
                                        .font(.title)
                                        .foregroundColor(post.isLiked(in: videoManager) ? .red : .white)
                                }
                                
                                Button(action: {}) {
                                    Image(systemName: "bubble.right.fill")
                                        .font(.title)
                                        .foregroundColor(.white)
                                }
                                
                                Button(action: {}) {
                                    Image(systemName: "arrowshape.turn.up.right.fill")
                                        .font(.title)
                                        .foregroundColor(.white)
                                }
                            }
                            .padding()
                            .background(.black.opacity(0.4))
                            .cornerRadius(20)
                            .padding(.trailing, 10)
                            .padding(.bottom, 250)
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
