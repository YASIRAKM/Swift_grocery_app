//
//  ShopItem.swift
//  grocerApp
//
//  Created by kawika on 17/12/25.
//

import SwiftUI

struct ShopItem: View {
    var imageName: String
    var name: String
    var price: Double
    var color: Color
    var selfIndex: Int
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 15).foregroundColor(color).opacity(0.25).frame(width: 170,height: 230)
            VStack{
                Image(imageName)
                    .resizable().frame(width: 80,height: 80)
                Text(name)
                Button(){
                    cartItems.append(shopItems[selfIndex])
                }label: {
                    Text("$\(String(format: "%.2f", price))").foregroundColor(.white).frame(width: 100,height: 40).background(color)
                }
            }
        }
    }
}

#Preview {
    ShopItem(imageName: "avocado", name: "Avocado", price: 4.00, color: Color.green, selfIndex: 1)
}
