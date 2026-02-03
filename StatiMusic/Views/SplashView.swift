//
//  SplashView.swift
//  Statify
//
//  Created by Kray Personal on 03/02/2026.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        VStack (alignment: .center){
            Image("icn_music_library")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
            Text("StatiMusic")
                .font(Font.largeTitle)
                .foregroundColor(Color.primaryBeige)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.primaryBlue.ignoresSafeArea())
            }
}

#Preview {
    SplashView()
}
