import Foundation
import Combine

class SongListViewModel: ObservableObject {
    @Published var songs: [Song] = []

    init() {
        loadSongs()
    }

    func loadSongs() {
        // Add dummy songs (like fetching from service)
        songs = [
            Song(id: UUID(), title: "Dreams", artist: "Fleetwood Mac"),
            Song(id: UUID(), title: "Blinding Lights", artist: "The Weeknd"),
            Song(id: UUID(), title: "Levitating", artist: "Dua Lipa")
        ]
    }
}
