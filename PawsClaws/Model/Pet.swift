//
//  Pet.swift
//  PawsClaws
//
//  Created by Syed Fahad Rasheed on 2026-07-09.
//

import Foundation

struct Pet: Identifiable, Codable {
    
    // Generates a unique ID
    let id = UUID()
    
    // Core pet details
    let name: String
    let age: Int
    let adoptionPrice : Double
    let imageName: String
    let description: String
    
    // Sorting and filterin
    let category: String
    let gender: String
    var isAvailable: Bool = true
    var isFavorite = false
    
    
}
