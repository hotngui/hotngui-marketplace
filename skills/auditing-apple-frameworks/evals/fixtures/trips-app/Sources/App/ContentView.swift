import SwiftUI

struct ContentView: View {
    @State private var trips: [Trip] = []

    var body: some View {
        NavigationStack {
            Group {
                if trips.isEmpty {
                    EmptyStateView(
                        title: "No Trips",
                        message: "Trips you add show up here.",
                        systemImage: "map",
                        actionTitle: "Add Trip",
                        action: addTrip
                    )
                } else {
                    List(trips) { trip in
                        Text(trip.name)
                    }
                }
            }
            .navigationTitle("Trips")
            .toolbar {
                Button("Add Trip", systemImage: "plus", action: addTrip)
            }
        }
    }

    private func addTrip() {
        trips.append(Trip(name: "New Trip"))
    }
}
