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
        Text("Hello, Wordle!")

    }

    
}

#Preview {
    WordleView()

}
