//
//  ContentView.swift
//  Wordle
//
//  Created by Marin Denić on 02.03.2026..
//

import SwiftUI

struct WordleView: View {
    
    //MARK: Data Owned By Me
    @State var word: String = ""
    
    
    // MARK: Data In
    @Environment(\.words) var words
    
    // MARK: - Body
    var body: some View {
        
        Text("WORDLE")
            .font(Font.largeTitle.bold())
        Divider()
        VStack {
            GuessesView(letters: Array(word))
                //Pitanje: kako napravit da ovaj padding bude responsive, a da nije samo hardkodiran broj?
                .padding(5)
        }
        Divider()
        KeyboardView()
            .padding()
        .task {
            if word.isEmpty {
                word = words.random(length: 5) ?? "NEMAM"
                print("here's the word: \(word)")
            }
        }


    }

    
}

#Preview {
    WordleView()

}
