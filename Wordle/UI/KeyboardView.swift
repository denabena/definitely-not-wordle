//
//  KeyboardView.swift
//  Wordle
//
//  Created by Marin Denić on 03.03.2026..
//

import SwiftUI

struct KeyboardView: View {
    
    var keyboard = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]
    var row1 = Array("QWERTYUIOP").map(Key.letter)
    var row2 = Array("ASDFGHJKL").map(Key.letter)
    var row3 = [.enter] + Array("ZXCVBNM").map(Key.letter) + [.backspace]
    
    var body: some View {
        
        VStack {
            keyboardRow(row1)
            keyboardRow(row2)
            keyboardRow(row3)
        }
    }
    
    //Pitanje: jel ovo bolje ovako kao funkcija ili samo kao zaseban view? Nekako mi se cinilo okej stavit samo kao funkciju s obzirom da se nigdi drugo nece koristit keyboardRow
    @ViewBuilder
    func keyboardRow(_ keyboardRow: [Key]) -> some View {
        HStack {
            ForEach(keyboardRow, id: \.self) {key in
                RoundedRectangle(cornerRadius: 8)
                    // Ovaj opacity mi je samo temporary. Poslije racunam dodat extension na color da dobijem malo svijetliju sivu.
                    .foregroundStyle(Color.secondary.opacity(0.5))
                    .overlay {
                        Text(key.title)
                            .foregroundStyle(.primary)
                            .fontWeight(.bold)
                }
                    .aspectRatio(1/2, contentMode: .fit)
                    // Pitanje: kako napravit da su mi enter i backspace keyevi malo veci od ovih ostalih? Chat mi je ponudia frame iako mi XCode kaze da je deprecated. Ovaj line mi se ne cini kao da ista radi jer setira maxWidth. Ako probas stavit minWidth, cijela stvar eksplodira.
                    .frame(maxWidth: key.isWide ? 60 : .infinity)
            }
                
        }
    }
}

enum Key: Hashable {
    case letter(Character)
    case enter
    case backspace
    
    var title: String {
        switch self {
        case .letter(let c): return String(c)
        case .enter: return "ENTER"
        case .backspace: return "⌫"
        }
    }

    var isWide: Bool {
        switch self {
        case .enter, .backspace: return true
        default: return false
        }
    }
}

#Preview {
    KeyboardView()
}
