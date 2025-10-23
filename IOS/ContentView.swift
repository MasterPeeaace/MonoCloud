import SwiftUI
import AVKit

struct ContentView: View {
    @State private var songTitle = "Sample Song"
    @State private var lyrics = "Sample lyrics..."
    
    var body: some View {
        VStack(spacing: 20) {
            Text(songTitle)
                .font(.title)
                .foregroundColor(.white)
            
            Text(lyrics)
                .font(.body)
                .foregroundColor(.gray)
                .lineLimit(5)
            
            HStack {
                Button(action: {
                    // TODO: Toggle play/pause via SoundCloud API
                }) {
                    Text("Play/Pause")
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                Button(action: {
                    // TODO: Skip to next track
                    fetchLyrics()
                }) {
                    Text("Next")
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
        }
        .padding()
        .background(Color.black.opacity(0.8))
    }
    
    func fetchLyrics() {
        // Placeholder: Fetch lyrics via Musixmatch API
        // Update songTitle and lyrics
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}