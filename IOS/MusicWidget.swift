import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), songTitle: "Sample Song", lyrics: "Sample lyrics...")
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), songTitle: "Sample Song", lyrics: "Sample lyrics...")
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let entries = [SimpleEntry(date: Date(), songTitle: "Sample Song", lyrics: "Sample lyrics...")]
        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let songTitle: String
    let lyrics: String
}

struct MusicWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(entry.songTitle)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
                .lineLimit(1)
            
            Text(entry.lyrics)
                .font(.system(size: 14, weight: .light))
                .foregroundColor(.gray)
                .lineLimit(3)
            
            HStack {
                Button(action: {}) {
                    Text("Play")
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.green)
                        .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: {}) {
                    Text("Next")
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.green)
                        .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding()
        .background(Color.black.opacity(0.5))
    }
}

struct MusicWidget: Widget {
    let kind: String = "MusicWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            MusicWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("MonoCloud Widget")
        .description("Control your SoundCloud music and view lyrics.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct MusicWidget_Previews: PreviewProvider {
    static var previews: some View {
        MusicWidgetEntryView(entry: SimpleEntry(date: Date(), songTitle: "Sample Song", lyrics: "Sample lyrics..."))
            .previewContext(WidgetPreviewContext(family: .systemMedium))
    }
}