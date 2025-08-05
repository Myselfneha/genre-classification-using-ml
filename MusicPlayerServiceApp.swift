import SwiftUI

@main
struct MusicPlayerServiceApp: App {
    var body: some Scene {
        WindowGroup {
            SongListView(viewModel: SongListViewModel())
        }
    }
}
