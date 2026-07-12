//
//  PetDetailView.swift
//  PawsClaws
//
//  Created by Syed Fahad Rasheed on 2026-07-09.
//

import SwiftUI
struct PetDetailView: View {
    
    let pet: Pet

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // placeholder image display
                Image(systemName: "pawprint.circle.fill")
                    .font(.system(size: 120))
                    .foregroundStyle(.brown)
                // Primary identifying header labels
                Text(pet.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text(pet.category)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                Divider()

                HStack {
                    Text("Age")
                    Spacer()
                    Text("\(pet.age) Years")
                }
                Divider()

                HStack {
                    Text("Gender")
                    Spacer()
                    Text(pet.gender)
                }
                Divider()

                HStack {
                    
                    Text("Adoption Fee")
                    Spacer()
                    Text("$\(Int(pet.adoptionPrice))")
                }
                Divider()

                HStack {
                    Text("Status")
                    Spacer()
                    // Dynamic color presentation based on pet state
                    Text(pet.isAvailable ? "Available" : "Not Available")
                        .foregroundStyle(
                            pet.isAvailable ? .green : .red
                        )
                }

                Divider()

                VStack(alignment: .leading) {

                    Text("Description")
                        .font(.headline)

                    Text(pet.description)

                }

            }
            .padding()

        }
        .navigationTitle("Pet Details")
        .navigationBarTitleDisplayMode(.inline)

    }
}

#Preview {

    PetDetailView(
        pet: PetsData.pets.first!
    )

}
