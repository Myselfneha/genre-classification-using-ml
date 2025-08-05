import SwiftUI

struct SongListView: View {
    @ObservedObject var viewModel: SongListViewModel

    var body: some View {
        NavigationView {
            List(viewModel.songs) { song in
                VStack(alignment: .leading) {
                    Text(song.title)
                        .font(.headline)
                    Text(song.artist)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }
            .navigationTitle("Songs")
            .onAppear {
                viewModel.loadSongs()
            }
        }
    }
}
