    //
    //  AboutView.swift
    //  PawsClaws
    //
    //  Created by Syed Fahad Rasheed on 2026-07-12.
    //

    import SwiftUI

    struct AboutView: View {
        var body: some View {
            VStack(spacing:20){
                // App branding icon
                Image(systemName: "pawprint.fill")
                    .font(.system(size:70))
                    .foregroundStyle(.brown)
                // Main  title
                Text("PawsClaws")
                    .font(.largeTitle.bold())

                Text("Pet Adoption App")

                Text("Created by")

                Text("Syed Fahad Rasheed")
                    .fontWeight(.bold)

            }
            .padding()
        }
    }

    #Preview {
        AboutView()
    }
