//
//  VideoPlaybackView.swift
//  social-graph
//
//  Created by Daniel Sule on 7/5/26.
//

import SwiftUI
import AVKit

struct VideoPlaybackView: View {
    let video: VideoData
    
    @StateObject private var videoManager = VideoManager()
    @State private var player = AVPlayer()
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                ZStack(alignment: .bottomTrailing){
                    CustomVideoPlayer(player: videoManager.currentPlayer)
                        .id(video.id)
                        .containerRelativeFrame([.horizontal, .vertical])
                        .onTapGesture {
                            videoManager.togglePlayBack()
                        }
                        .onAppear {
                            self.handlePlayback()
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
                                if let url = URL(string: video.videoFiles.first?.link ?? ""){
                                    videoManager.retry(video: video, url: url)
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.black.opacity(0.7))
                    }
                    VStack(alignment: .leading, spacing: 8){
                        NavigationLink(destination: ProfileView(videos: videoManager.videos)){
                            Text(video.user.name)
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
                        Button(action: { videoManager.toggleLike(for: video) }) {
                            Image(systemName: video.isLiked(in: videoManager) ? "heart.fill" : "heart")
                                .font(.title)
                                .foregroundColor(video.isLiked(in: videoManager) ? .red : .white)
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
                    .scrollTargetBehavior(.paging)
                    .scrollContentBackground(.hidden)
                    .ignoresSafeArea()
                }
            }
            .scrollTargetBehavior(.paging)
            .scrollContentBackground(.hidden)
            .ignoresSafeArea()
        }
    }
    
    private func handlePlayback() {
           if let url = URL(string: video.videoFiles.first?.link ?? "") {
               videoManager.playVideo(for: video.id, url: url)
        }
    }
}
