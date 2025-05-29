//
//  ContentView.swift
//  Memorize
//
//  Created by Jayden Cruz on 5/21/25.
//

import SwiftUI

struct ContentView: View {
     
    let emojis: [String] = ["1","2","3","4", "5", "6", "7", "8"]
    @State var cardCount: Int = 4
    var body: some View {
        VStack {
            ScrollView{
                cards
            }
            Spacer()
            cardCountAdjusters
        }
        .padding()
        
        
    }
    
    var cardCountAdjusters: some View {
        HStack{
            cardRemover
            Spacer()
            cardAdder
        }
        .imageScale(.large)
        .font(.largeTitle)
    }
    
    var cards: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 65))])  {
            ForEach(0..<cardCount, id: \.self) { index in
                CardView(content: emojis[index])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundColor(.red)
    }
    
    func cardCountAdjuster(by offset: Int, symbol: String) -> some View {
        
        Button (action: {
            cardCount += offset
        }, label: {
            Image(systemName: symbol)
        })
        .disabled(cardCount + offset < 1 || cardCount + offset > emojis.count)
        
        
        
    }
    
    
    var cardRemover: some View {
        return cardCountAdjuster(by: -1, symbol: "rectangle.stack.badge.minus.fill")
        
    }
    
    
    
    var cardAdder: some View {
        return cardCountAdjuster(by: +1, symbol: "rectangle.stack.badge.plus.fill")
    }
    
    struct CardView: View {
        let content: String
        @State var isFaceUp = true
        
        var body: some View {
            ZStack  {
                let base = RoundedRectangle(cornerRadius: 2)
                Group {
                    base.foregroundColor(.white)
                    base.strokeBorder(lineWidth: 3)
                    Text(content).font(.largeTitle)
                }
                .opacity(isFaceUp ? 1: 0)
                base.fill().opacity(isFaceUp ? 0 : 1)
            }
            .onTapGesture {
                print("tapped")
                isFaceUp.toggle()
            }
        }
    }
    
}
    
    
    #Preview() {
       ContentView()
    }

