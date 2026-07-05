//
//  ContentView.swift
//  social-graph
//
//  Created by Daniel Sule on 7/2/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack{
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world! Let's try this out!")
                    .padding()
                NavigationLink(destination: FeedView()) {
                    Text("Go to FeedView")
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                NavigationLink(destination: VideoView()) {
                    Text("Go to VideoView")
                        .padding()
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                Text("Knock, knock!")
                    .padding()
                    .background(Color.yellow, in: RoundedRectangle(cornerRadius: 8))
                Text("Who's there?!")
                    .padding()
                    .background(Color.teal, in: RoundedRectangle(cornerSize: CGSize(width: 10, height: 50)))
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
