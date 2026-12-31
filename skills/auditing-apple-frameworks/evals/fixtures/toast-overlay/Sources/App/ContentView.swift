import SwiftUI

struct ContentView: View {
    @State private var trips = [Trip(name: "Lisbon"), Trip(name: "Oslo")]
    @State private var message: String?

    var body: some View {
        NavigationStack {
            List(trips) { trip in
                Text(trip.name)
            }
            .navigationTitle("Trips")
            .toolbar {
                Button("Add Trip", systemImage: "plus", action: addTrip)
            }
        }
        .toast(message: $message)
    }

    private func addTrip() {
        trips.append(Trip(name: "New Trip"))
        message = "Trip added"
    }
}
