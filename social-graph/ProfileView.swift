//
//  ProfileView.swift
//  social-graph
//
//  Created by Daniel Sule on 7/4/26.
//

import SwiftUI

struct ProfileView: View {
    let videos: [VideoData]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack(alignment: .leading) {
                    HStack{
                        Image(systemName: "person")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .cornerRadius(10)
                            .foregroundStyle(.tint)
                        Text("User Name")
                            .multilineTextAlignment(.leading)
                            .padding()
                        VStack{
                            Text("\(videos.count)")
                            Text("Videos")
                        }
                        .padding()
                        VStack{
                            Text("10k")
                            Text("Likes")
                        }
                        .padding()
                    }
                    Divider()
                        .frame(height: 10)
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(videos) { video in
                            ZStack(alignment: .bottomLeading){
                                NavigationLink(destination: VideoPlaybackView(video: video)){
                                    AsyncImage(url: URL(string: video.image)) { image in
                                        image.resizable()
                                            .scaledToFit()
                                            .frame(height: 250)
                                            .clipped()
                                    } placeholder: {
                                        Rectangle()
                                            .foregroundColor(.gray.opacity(0.3))
                                            .frame(height: 250)
                                            .clipped()
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .navigationTitle("Profile")
        }
    }
}
