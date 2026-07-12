//
//  HomeView.swift
//  PawsClaws
//
//  Created by Syed Fahad Rasheed on 2026-07-09.
//

import SwiftUI

struct HomeView: View {
    // variables for filtering, sorting, and modal presentation
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    @State private var showAbout = false
    @State private var selectedSort: SortOption = .name
    @State private var showDeletedDialog = false
    @State private var selectedPetName = ""
    
    // Sorting categories available in the toolbar menu
    enum SortOption {
        case name
        case age
        case price
    }
    //filters and sorts the static data
    var filterdPets: [Pet] {
           
        let filtered = PetsData.pets.filter { pet in
            
            let matchSearch = searchText.isEmpty || pet.name.localizedCaseInsensitiveContains(searchText)
            
            let matchCategory = selectedCategory == "All" || pet.category == selectedCategory
            
            return matchSearch && matchCategory
            
        }
        
        //sort method to the filtered subset
        switch selectedSort {
        case .name:
            return filtered.sorted{
                $0.name < $1.name
            }
            
        case .age:
            return filtered.sorted{
                $0.age < $1.age
            }
            
            
        case .price:
            return filtered.sorted{
                $0.adoptionPrice < $1.adoptionPrice
            }
        }
        
    }
    
    var body: some View {
        NavigationStack {
            
            VStack {
                HStack(spacing: 20) {
                    
                    Image(systemName: "pawprint.fill")
                        .font(Font.largeTitle.bold())
                        .foregroundStyle(.brown)
                    
                    Text("Paws Claws")
                        .font(Font.largeTitle.bold())
                    
                    
                    Image(systemName: "bird.fill")
                        .font(Font.largeTitle.bold())
                        .foregroundStyle(.green)
                }
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(alignment: .center, spacing: 20){
                        
                        Button("All"){
                            selectedCategory = "All"
                            
                            
                        }
                        Button{
                            selectedCategory = "Cat"
                        } label: {
                            Text("🐱 Cats")
                        }
                        .foregroundStyle(
                            selectedCategory == "Cat"
                            ? .white: .primary
                        )
                        .background(
                            selectedCategory == "Cat" ?
                            Color.red: Color.gray.opacity(0.5)
                        )
                        .clipShape(Capsule())
                        
                        Button{
                            selectedCategory = "Dog"
                            
                        } label: {
                            
                            Text("🐶 Dogs")
                            
                        }
                        .foregroundStyle(
                            selectedCategory == "Dog"
                            ? .white: .primary
                        )
                       
                        .background(
                            selectedCategory == "Dog"
                            ? Color.blue: Color.gray.opacity(0.5)
                        )
                        .clipShape(Capsule())
                        
                        Button{
                            selectedCategory = "Bird"
                        } label: {
                            Text("🐦 Birds")
                        }
                        
                        .foregroundStyle(
                            selectedCategory == "Bird"
                            ? .white: .primary)
                        .background(
                            selectedCategory == "Bird"
                            ? Color.yellow: Color.gray.opacity(0.5)
                        )
                        .clipShape(Capsule())
                        
                        
                        Button{
                            selectedCategory = "Fish"
                        } label: {
                            Text("🐠 Fish")
                        }
                        .foregroundStyle(
                            selectedCategory == "Fish"
                            ? .white: .primary)
                        .background(
                            selectedCategory == "Fish"
                            ? Color.teal: Color.gray.opacity(0.5)
                            
                        )
                        
                        .clipShape(Capsule())
                    }
                    
                    
                    . padding(.horizontal)
                    
                    
                    
                }
                
                //state switching based on filter output
                if filterdPets.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "pawprint.circle")
                            .font(.system(size: 80))
                            .foregroundStyle(.gray)
                        Text("No Pets Found")
                            .font(.title2)
                        Text("Try another search.")
                            .foregroundStyle(.secondary)
                    }
                } else {
                    List(filterdPets){ pet in
                        NavigationLink {
                            PetDetailView(pet: pet)
                        } label: {
                            PetCardView(pet: pet)
                            
                        }
                        // Swipe action container for immediate item management
                        .swipeActions{
                            Button {
                                selectedPetName = pet.name
                                showDeletedDialog = true
                               } label: {
                                   Label("Delete", systemImage: "trash")
                               }
                               .tint(.red)
                        }
                        // Quick context actions on long press
                        .contextMenu {
                            Button{
                                print("View \(pet.name)")
                            } label: {
                                Label("View", systemImage: "eye")
                            }
                            
                            Button{
                                print("favorite \(pet.name)")
                            } label: {
                                Label("favorite", systemImage: "heart.fill")
                            }
                            
                            Button{
                                print("share \(pet.name)")
                            } label: {
                                Label("share", systemImage: "square.and.arrow.up")
                            }
                            
                        }
                    }
                    .searchable(text: $searchText, prompt: "Search pets")
                }
                }
                    .navigationTitle("Home")
                    .toolbar{
                        ToolbarItem(placement: .topBarLeading){ Image(systemName: "pawprint")
                        }
                        // Sort configuration action menu
                        ToolbarItem(placement: .topBarTrailing){
                            Menu {
                                Button("Sort by Name") {
                                selectedSort = .name
                                       }
                               Button("Sort by Age") {
                                selectedSort = .age
                                       }
                                Button("Sort by Price") {
                                 selectedSort = .price
                                       }
                                   } label: {
                                       Image(systemName: "arrow.up.arrow.down.circle")

                                   }

                               
                            
                        }
                        ToolbarItem(placement: .topBarTrailing){
                            Button{
                                showAbout = true
                                
                            } label:{
                                // About view trigger button
                                Image(systemName: "info.circle")
                            }
                        }
                    } .sheet(isPresented: $showAbout){
                        AboutView()
                    }
                            .confirmationDialog("delete the seletcted pet \(selectedPetName)?", isPresented: $showDeletedDialog)
                        {
                            Button("Delete", role: .destructive){
                                print("Deleted \(selectedPetName)")
                            }
                            Button("Cancel", role: .cancel) { }
                        
                    }
                    
            }
            }
            
}

#Preview {
    HomeView()
}
