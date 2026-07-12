//
//  PetCardView.swift
//  PawsClaws
//
//  Created by Syed Fahad Rasheed on 2026-07-09.
//

import SwiftUI

struct PetCardView: View {
    
    let pet : Pet
    
    
    var body: some View {
        HStack(spacing: 15){
            // Placeholder pet thumbnail
            Image(systemName: "pawprint.circle.fill")
                .font(.largeTitle)
                .foregroundStyle(.brown)
            // Text stack containing core pet parameters
            VStack(alignment: .leading) {
                
                Text(pet.name)
                    .font(.headline)
                
                Text(" \(pet.age) years old ")
                    .font(.caption2)
                
                Text(pet.category)
                    .font(.caption)
                
                Text(pet.isAvailable ? "Available" : "Not Available")
                    .font(.headline)
                    .foregroundStyle(
                        pet.isAvailable ? .green : .red
                    )
                
            } //Vstack ends
            
            Spacer()
            Text("$\(Int(pet.adoptionPrice))")
                .fontWeight(.bold)
            Image(systemName: "heart")
                .foregroundStyle(.red)
            
        } // HStack ends
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(25)
    } // body ends
} // petcard view ends

#Preview {
    PetCardView(pet: PetsData.pets.first!)
}
