//
//  FeedView.swift
//  social-graph
//
//  Created by Daniel Sule on 7/4/26.
//

import SwiftUI
import Combine
import Foundation
import AVKit

class FeedViewModel: ObservableObject {
    @Published var videos: [VideoData] = []
    private var activePlayer: AVPlayer?
    var currentlyPlayingID: Int?
    
    private let jsonData = """
        [{
            "id": 27333200,
            "width": 3840,
            "height": 2160,
            "duration": 10,
            "full_res": null,
            "tags": [],
            "url": "https://www.pexels.com/video/two-older-men-walking-outside-27333200/",
            "image": "https://images.pexels.com/videos/27333200/health-laughing-outside-two-people-27333200.jpeg?auto=compress&cs=tinysrgb&fit=crop&h=630&w=1200",
            "avg_color": null,
            "user": {
                "id": 55954677,
                "name": "Centre for Ageing Better",
                "url": "https://www.pexels.com/@centre-for-ageing-better-55954677"
            },
            "video_files": [
                {
                    "id": 12120265,
                    "quality": null,
                    "file_type": "video/mp4",
                    "width": 640,
                    "height": 360,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/27333200/12120265_640_360_25fps.mp4",
                    "size": 1591859
                },
                {
                    "id": 12120266,
                    "quality": null,
                    "file_type": "video/mp4",
                    "width": 960,
                    "height": 540,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/27333200/12120266_960_540_25fps.mp4",
                    "size": 3049897
                },
                {
                    "id": 12120267,
                    "quality": null,
                    "file_type": "video/mp4",
                    "width": 1280,
                    "height": 720,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/27333200/12120267_1280_720_25fps.mp4",
                    "size": 5176141
                },
                {
                    "id": 12120268,
                    "quality": null,
                    "file_type": "video/mp4",
                    "width": 1920,
                    "height": 1080,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/27333200/12120268_1920_1080_25fps.mp4",
                    "size": 12110690
                },
                {
                    "id": 12120269,
                    "quality": null,
                    "file_type": "video/mp4",
                    "width": 2560,
                    "height": 1440,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/27333200/12120269_2560_1440_25fps.mp4",
                    "size": 22739987
                },
                {
                    "id": 12120270,
                    "quality": null,
                    "file_type": "video/mp4",
                    "width": 3840,
                    "height": 2160,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/27333200/12120270_3840_2160_25fps.mp4",
                    "size": 59174157
                }
            ],
            "video_pictures": [
                {
                    "id": 22403372,
                    "nr": 0,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-0.jpg"
                },
                {
                    "id": 22403373,
                    "nr": 1,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-1.jpg"
                },
                {
                    "id": 22403374,
                    "nr": 2,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-2.jpg"
                },
                {
                    "id": 22403375,
                    "nr": 3,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-3.jpg"
                },
                {
                    "id": 22403376,
                    "nr": 4,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-4.jpg"
                },
                {
                    "id": 22403377,
                    "nr": 5,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-5.jpg"
                },
                {
                    "id": 22403378,
                    "nr": 6,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-6.jpg"
                },
                {
                    "id": 22403379,
                    "nr": 7,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-7.jpg"
                },
                {
                    "id": 22403380,
                    "nr": 8,
                    "picture": "https://images.pexels.com/videos/27333200/pictures/preview-8.jpg"
                }
            ]
        },
        {
            "id": 6655746,
            "width": 1920,
            "height": 1080,
            "duration": 12,
            "full_res": null,
            "tags": [],
            "url": "https://www.pexels.com/video/men-teaching-kids-how-to-use-bow-and-arrow-6655746/",
            "image": "https://images.pexels.com/videos/6655746/pexels-photo-6655746.jpeg?auto=compress&cs=tinysrgb&fit=crop&h=630&w=1200",
            "avg_color": null,
            "user": {
                "id": 3149039,
                "name": "RDNE Stock project",
                "url": "https://www.pexels.com/@rdne"
            },
            "video_files": [
                {
                    "id": 10125958,
                    "quality": "sd",
                    "file_type": "video/mp4",
                    "width": 640,
                    "height": 360,
                    "fps": 30.0,
                    "link": "https://videos.pexels.com/video-files/6655746/6655746-sd_640_360_30fps.mp4",
                    "size": 969584
                },
                {
                    "id": 10125993,
                    "quality": "hd",
                    "file_type": "video/mp4",
                    "width": 1280,
                    "height": 720,
                    "fps": 30.0,
                    "link": "https://videos.pexels.com/video-files/6655746/6655746-hd_1280_720_30fps.mp4",
                    "size": 3413575
                },
                {
                    "id": 10126048,
                    "quality": "hd",
                    "file_type": "video/mp4",
                    "width": 1920,
                    "height": 1080,
                    "fps": 30.0,
                    "link": "https://videos.pexels.com/video-files/6655746/6655746-hd_1920_1080_30fps.mp4",
                    "size": 8821078
                },
                {
                    "id": 10126115,
                    "quality": "sd",
                    "file_type": "video/mp4",
                    "width": 426,
                    "height": 240,
                    "fps": 30.0,
                    "link": "https://videos.pexels.com/video-files/6655746/6655746-sd_426_240_30fps.mp4",
                    "size": 574544
                },
                {
                    "id": 10126196,
                    "quality": "sd",
                    "file_type": "video/mp4",
                    "width": 960,
                    "height": 540,
                    "fps": 30.0,
                    "link": "https://videos.pexels.com/video-files/6655746/6655746-sd_960_540_30fps.mp4",
                    "size": 2209308
                }
            ],
            "video_pictures": [
                {
                    "id": 4876057,
                    "nr": 0,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-0.jpg"
                },
                {
                    "id": 4876064,
                    "nr": 1,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-1.jpg"
                },
                {
                    "id": 4876072,
                    "nr": 2,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-2.jpg"
                },
                {
                    "id": 4876078,
                    "nr": 3,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-3.jpg"
                },
                {
                    "id": 4876086,
                    "nr": 4,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-4.jpg"
                },
                {
                    "id": 4876092,
                    "nr": 5,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-5.jpg"
                },
                {
                    "id": 4876101,
                    "nr": 6,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-6.jpg"
                },
                {
                    "id": 4876121,
                    "nr": 7,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-7.jpg"
                },
                {
                    "id": 4876132,
                    "nr": 8,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-8.jpg"
                },
                {
                    "id": 4876145,
                    "nr": 9,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-9.jpg"
                },
                {
                    "id": 4876151,
                    "nr": 10,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-10.jpg"
                },
                {
                    "id": 4876159,
                    "nr": 11,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-11.jpg"
                },
                {
                    "id": 4876164,
                    "nr": 12,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-12.jpg"
                },
                {
                    "id": 4876180,
                    "nr": 13,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-13.jpg"
                },
                {
                    "id": 4876188,
                    "nr": 14,
                    "picture": "https://images.pexels.com/videos/6655746/pictures/preview-14.jpg"
                }
            ]
        },
        {
            "id": 8379044,
            "width": 3840,
            "height": 2160,
            "duration": 10,
            "full_res": null,
            "tags": [],
            "url": "https://www.pexels.com/video/people-smiling-and-posing-8379044/",
            "image": "https://images.pexels.com/videos/8379044/pexels-photo-8379044.jpeg?auto=compress&cs=tinysrgb&fit=crop&h=630&w=1200",
            "avg_color": null,
            "user": {
                "id": 3649784,
                "name": "Kampus Production",
                "url": "https://www.pexels.com/@kampus"
            },
            "video_files": [
                {
                    "id": 10803187,
                    "quality": "uhd",
                    "file_type": "video/mp4",
                    "width": 3840,
                    "height": 2160,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/8379044/8379044-uhd_3840_2160_25fps.mp4",
                    "size": 26281839
                },
                {
                    "id": 10803192,
                    "quality": "sd",
                    "file_type": "video/mp4",
                    "width": 640,
                    "height": 360,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/8379044/8379044-sd_640_360_25fps.mp4",
                    "size": 736647
                },
                {
                    "id": 10803206,
                    "quality": "hd",
                    "file_type": "video/mp4",
                    "width": 1280,
                    "height": 720,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/8379044/8379044-hd_1280_720_25fps.mp4",
                    "size": 3301290
                },
                {
                    "id": 10803217,
                    "quality": "sd",
                    "file_type": "video/mp4",
                    "width": 960,
                    "height": 540,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/8379044/8379044-sd_960_540_25fps.mp4",
                    "size": 2094309
                },
                {
                    "id": 10803226,
                    "quality": "uhd",
                    "file_type": "video/mp4",
                    "width": 2560,
                    "height": 1440,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/8379044/8379044-uhd_2560_1440_25fps.mp4",
                    "size": 14726805
                },
                {
                    "id": 10803239,
                    "quality": "hd",
                    "file_type": "video/mp4",
                    "width": 1920,
                    "height": 1080,
                    "fps": 25.0,
                    "link": "https://videos.pexels.com/video-files/8379044/8379044-hd_1920_1080_25fps.mp4",
                    "size": 6250887
                }
            ],
            "video_pictures": [
                {
                    "id": 8124220,
                    "nr": 0,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-0.jpeg"
                },
                {
                    "id": 8124223,
                    "nr": 1,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-1.jpeg"
                },
                {
                    "id": 8124227,
                    "nr": 2,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-2.jpeg"
                },
                {
                    "id": 8124231,
                    "nr": 3,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-3.jpeg"
                },
                {
                    "id": 8124235,
                    "nr": 4,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-4.jpeg"
                },
                {
                    "id": 8124242,
                    "nr": 5,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-5.jpeg"
                },
                {
                    "id": 8124248,
                    "nr": 6,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-6.jpeg"
                },
                {
                    "id": 8124256,
                    "nr": 7,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-7.jpeg"
                },
                {
                    "id": 8124265,
                    "nr": 8,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-8.jpeg"
                },
                {
                    "id": 8124272,
                    "nr": 9,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-9.jpeg"
                },
                {
                    "id": 8124283,
                    "nr": 10,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-10.jpeg"
                },
                {
                    "id": 8124290,
                    "nr": 11,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-11.jpeg"
                },
                {
                    "id": 8124292,
                    "nr": 12,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-12.jpeg"
                },
                {
                    "id": 8124294,
                    "nr": 13,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-13.jpeg"
                },
                {
                    "id": 8124296,
                    "nr": 14,
                    "picture": "https://images.pexels.com/videos/8379044/pictures/preview-14.jpeg"
                }
            ]
        }]
        """.data(using: .utf8)!
    
    func loadFeed(){
        loadVideos(from: jsonData)
    }
    
    func handleViewChange(for videoID: Int?) {
        guard let videoID = videoID, let post = videos.first(where: {$0.id == videoID}) else {return}
        
        //pause playback on old video
        activePlayer?.pause()
        //consider releasing resources
        
        //start playback on new video
        let videoLink = post.videoFiles.first(where: {$0.height == 1080 })?.link ?? post.videoFiles[0].link
        if let url = URL(string: videoLink) {
            let asset = AVURLAsset(url: url)
            let playerItem = AVPlayerItem(asset: asset)
            let player = AVPlayer(playerItem: playerItem)
            self.activePlayer = player
            self.currentlyPlayingID = videoID
            player.play()
        }
    }
    
    func getPlayer(for id: Int) -> AVPlayer? {
        return currentlyPlayingID == id ? activePlayer : nil
    }
    
    func loadVideos(from data: Data) {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        do {
            self.videos = try decoder.decode([VideoData].self, from: data)
        }
        catch {
            print("Decoding error: \(error)")
        }
    }
}

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    @State private var scrolledID: Int?
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 0) {
                    ForEach(viewModel.videos) { post in
                        ZStack {
                            if var player = viewModel.getPlayer(for: post.id) {
                                VideoPlayer(player: player)
                                    .onAppear{
                                        if let link = post.videoFiles.first?.link {
                                            player = AVPlayer(url: URL(string: link)!)
                                        }
                                    }
                            } else {
                                Color.black
                            }
                        }
                        .containerRelativeFrame([.horizontal, .vertical])
                        .id(post.id)
                    }
                }
                .scrollTargetLayout()
            }
            .scrollPosition(id: $scrolledID)
            .scrollTargetBehavior(.paging)
            .ignoresSafeArea()
            .onChange(of: scrolledID) { _, newID in
                viewModel.handleViewChange(for: newID)
            }
            .onAppear {
                viewModel.loadFeed()
                scrolledID = viewModel.videos.first?.id
            }
        }
    }
}

#Preview {
    FeedView()
}
