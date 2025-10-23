import AppIntents
import Foundation

struct MusicControlIntent: AppIntent {
    static var title: LocalizedStringResource = "Control Music"
    
    @Parameter(title: "Action")
    var action: String
    
    func perform() async throws -> some IntentResult {
        // TODO: Handle play/pause or next via SoundCloud API
        if action == "play_pause" {
            // Toggle playback
        } else if action == "next" {
            // Skip to next track
            // Fetch lyrics
        }
        return .result()
    }
}