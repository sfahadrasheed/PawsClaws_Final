//
//  PetsData.swift
//  PawsClaws
//
//  Created by Syed Fahad Rasheed on 2026-07-09.
//

import Foundation
//mock data inside the app
struct PetsData{
    static let pets : [Pet] = [
      
      Pet(
                 name: "Bella",
                 age: 2,
                 adoptionPrice: 150,
                 imageName: "bella",
                 description: "Bella is a playful and friendly dog who loves children.",
                 category: "Dog",
                 gender: "Female"
             ),

             Pet(
                 name: "Max",
                 age: 3,
                 adoptionPrice: 200,
                 imageName: "max",
                 description: "Max is energetic and enjoys long walks in the park.",
                 category: "Dog",
                 gender: "Male"
             ),

             Pet(
                 name: "Luna",
                 age: 1,
                 adoptionPrice: 120,
                 imageName: "luna",
                 description: "Luna is a calm and affectionate cat who loves cuddles.",
                 category: "Cat",
                 gender: "Female"

             ),

             Pet(
                 name: "Charlie",
                 age: 4,
                 adoptionPrice: 180,
                 imageName: "charlie",
                 description: "Charlie is a loyal companion with a gentle personality.",
                 category: "Dog",
                 gender: "Male"
             ),

             Pet(
                 name: "Coco",
                 age: 2,
                 adoptionPrice: 90,
                 imageName: "coco",
                 description: "Coco is a colorful bird that enjoys singing every morning.",
                 category: "Bird",
                 gender: "Female"
             ),

             Pet(
                 name: "Nemo",
                 age: 1,
                 adoptionPrice: 40,
                 imageName: "nemo",
                 description: "Nemo is a beautiful tropical fish perfect for beginners.",
                 category: "Fish",
                 gender: "Male"
             )

         ]

     }
