//
//  VideoManager.swift
//  social-graph
//
//  Created by Daniel Sule on 7/5/26.
//
import Combine
import Foundation
import SwiftUI
import AVKit

enum LoadingState {
    case idle, loading, playing, error(Error)
}

class VideoManager: ObservableObject {
    @Published private(set) var videos: [VideoData] = []
    @Published var currentPlayer: AVPlayer?
    @Published var activeVideoID: Int?
    @Published var loadingState: LoadingState = .idle
    @Published var likedVideoIDs: Set<Int> = []
    private var currentPage = 1
    private var isFetching = false
    private var playerItemObserver: NSKeyValueObservation?
    
    init(){
        Task.init{
            await retrieveVideos()
        }
    }
    
    
    func playVideo(for id: Int, url: URL){
        guard activeVideoID != id else {return}
        self.loadingState = .loading
        
        currentPlayer?.pause()
        
        let playerItem = AVPlayerItem(url: url)
        playerItemObserver = playerItem.observe(\.status, options: [.new]) { [weak self] item, change in
            DispatchQueue.main.async {
                switch item.status {
                case .readyToPlay:
                    self?.loadingState = .playing
                case .failed:
                    self?.loadingState = .error(item.error ?? NSError(domain: "VideoError", code: -1))
                default:
                    break
                }
            }
        }
        
        let newPlayer = AVPlayer(playerItem: playerItem)
        self.activeVideoID = id
        self.currentPlayer = newPlayer
        newPlayer.play()
    }
    
    func togglePlayBack(){
        guard let player = currentPlayer else {return}
        
        if player.timeControlStatus == .playing {
            player.pause()
        } else {
            player.play()
        }
    }
    
    func toggleLike(for video: VideoData){
        if likedVideoIDs.contains(video.id){
            likedVideoIDs.remove(video.id)
        } else {
            likedVideoIDs.insert(video.id)
        }
    }
    
    func retry(video: VideoData, url: URL) {
        self.loadingState = .loading
        self.currentPlayer = nil
        playVideo(for: video.id, url: url)
    }
    
    func retrieveVideos() async {
        do {
            guard !isFetching else {return}
            guard currentPage != 11 else {return}
            isFetching = true
            
            guard let url = URL(string:  "https://api.pexels.com/videos/search?query=people&per_page=20&page=\(currentPage)&orientation=portrait") else { fatalError("Missing URL") }
            
            var urlRequest = URLRequest(url: url)
            urlRequest.setValue("4WFyXDNXp186sVtXvKIeIBvHts35hRnIzHHyh59MY9PtuKKVl9Jw1X6A", forHTTPHeaderField: "Authorization")
            
            let (data, response) = try await URLSession.shared.data(for: urlRequest)
            
            guard (response as? HTTPURLResponse)?.statusCode == 200 else {
                fatalError("Error while fetching data")
            }
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            let decodedData = try decoder.decode(ResponseBody.self, from: data)
            
            self.currentPage += 1
            self.isFetching = false
            self.videos.append(contentsOf: decodedData.videos)
            
//            self.videos = []
//            self.videos = decodedData.videos
            
        } catch {
            print("Error fetching data from Pexels: \(error)")
        }
    }
}

struct ResponseBody: Decodable {
    var page: Int
    var perPage: Int
    var totalResults: Int
    var url: String
    var videos: [VideoData]
}

struct VideoData: Identifiable, Codable {
    let id: Int
    let width: Int
    let height: Int
    let duration: Int
    let url: String
    let image: String
    let videoFiles: [VideoFile]
    let videoPictures: [VideoPicture]
    let user: User
    
    func isLiked(in manager: VideoManager) -> Bool {
        return manager.likedVideoIDs.contains(self.id)
    }
    
    struct VideoFile: Codable {
        let id: Int
        let width: Int
        let height: Int
        let size: Int
        let link: String
    }
    
    struct VideoPicture: Codable {
        let id: Int
        let picture: String
    }
    
    struct User: Codable {
        let id: Int
        let name: String
    }
}

struct CustomVideoPlayer: UIViewControllerRepresentable {
    let player: AVPlayer?
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let controller = AVPlayerViewController()
        controller.showsPlaybackControls = false
        controller.videoGravity = .resizeAspectFill
        return controller
    }
    
    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context){
        uiViewController.player = player
    }
}
