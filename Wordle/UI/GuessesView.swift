//
//  GuessesView.swift
//  Wordle
//
//  Created by Marin Denić on 03.03.2026..
//

import SwiftUI

struct GuessesView: View {
    
    let letters: [Character]
    
    var body: some View {
        // Hardkodirano na 6 jer u wordleu ima 6 sansi za pogodit tocnu rijec
        ForEach(1...6, id: \.self) { index in
            HStack {
                ForEach(letters.indices , id: \.self) { index in
                    // nisam znao koji je najcesci nacin da se napravi inline border oko Rectangle jer se Rectangle ne ponasa kao InsettableShape
                    // jedna mi je ideja bila samo uzeti Rounded Rectangle pa mu stavit border radius: 0, a druga mi je bila ova. Meni se mozda cak cini RoundedRectangle(border radius: 0) malo cleaner iako je vise ambiguous
                    // Pitanje: sta je bolje ako uopce ima neke znacajne razlike?
                    Rectangle()
                        // gledao sam kako napravit da su mi kvadratici iste boje kao pozadina bez da naravno stavim Color.white jer onda samo izgleda sugavo u dark modeu.
                        // naisao sam i na .colorInvert() sta je rijesilo problem, ali mi se cini kao da bi stvorilo vise problema down the line
                        // Pitanje: jel okej koristit ovaj Color(.systemBackground) iako je to iz UI Kit-a ?
                        .fill(Color(.systemBackground))
                        .overlay {
                            Rectangle().stroke(.gray, lineWidth: 3)
                            Text(String(letters[index]))
                        }
                        .aspectRatio(1, contentMode: .fit)
                }
            }
        }
    }
}

#Preview {
    //GuessesView()
}
