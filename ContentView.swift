
import SwiftUI

struct Song {
    let title: String
    let artist: String
}

struct ContentView: View {
    
    let songs = [
        Song(title: "Song 1", artist: "Drake"),
        Song(title: "Song 2", artist: "Taylor Swift"),
        Song(title: "Song 3", artist: "Drake"),
        Song(title: "Song 4", artist: "The Weeknd"),
        Song(title: "Song 5", artist: "Taylor Swift"),
        Song(title: "Song 6", artist: "SZA")
    ]
    
    @State private var shuffledSongs: [Song] = []
    
    var body: some View {
        VStack {
            Text("My Playlist")
                .font(.largeTitle)
                .bold()
            
            List(shuffledSongs, id: \.title) { song in
                VStack(alignment: .leading) {
                    Text(song.title)
                        .font(.headline)
                    Text(song.artist)
                        .foregroundColor(.gray)
                }
            }
            
            Button("Shuffle Playlist") {
                shuffledSongs = shuffleWithoutSameArtist()
            }
            .buttonStyle(.borderedProminent)
            .padding()
        }
        .onAppear {
            shuffledSongs = shuffleWithoutSameArtist()
        }
    }
    
    func shuffleWithoutSameArtist() -> [Song] {
        var remaining = songs
        var result: [Song] = []
        var lastArtist = ""
        
        while !remaining.isEmpty {
            let choices = remaining.filter { $0.artist != lastArtist }
            
            if let song = choices.randomElement() {
                result.append(song)
                lastArtist = song.artist
                remaining.removeAll { $0.title == song.title }
            } else {
                // If no valid choice exists, finish with the remaining songs
                result.append(contentsOf: remaining)
                break
            }
        }
        
        return result
    }
}


