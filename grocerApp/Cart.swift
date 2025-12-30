//
//  Cart.swift
//  grocerApp
//
//  Created by kawika on 30/12/25.
//

import SwiftUI

struct Cart: View {
    @State var totalPrice = 0.00
    var body: some View {
        VStack(alignment: .leading, spacing: 16){
            Text("My Cart")
                    .font(.system(size: 44, weight: .semibold, design: .rounded)).foregroundColor(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

            List{
                ForEach(0..<cartItems.endIndex,id:\.self){item in
                    HStack{
                        Image(cartItems[item][0] as! String).resizable().frame(width: 40, height: 40)
                        VStack(spacing: 5){
                            Text(cartItems[item][1] as! String).foregroundColor(.black)
                            Text("$\(String(format: "%.2f", (cartItems[item][2] as! Double)))").foregroundColor(.gray)
                        }
                    }.listRowBackground(Color.white)
                    
                }.onDelete{IndexSet in
                    for index in IndexSet {
                          
                        let price = cartItems[index][2] as! Double
                               totalPrice -= price
                       }
                    cartItems.remove(atOffsets: IndexSet)}
            }.scrollContentBackground(.hidden)   // 👈 critical line
                .background(Color.white)
                
            Spacer()
            ZStack{
                RoundedRectangle(cornerRadius: 15).foregroundColor(.green).opacity(0.8).frame( width: 320,height: 120)
                VStack{
                    Text("Total Price").foregroundColor(.white).font(.system(size: 20)).frame(width: 350,alignment: .leading).padding(.leading,60)
                    Text("$\(String(format: "%.2f", totalPrice))").foregroundColor(.white).font(.system(size: 26, weight: .bold)).frame(width: 350,alignment: .leading).padding(.leading,60)
                    
                   
                }
                Button(){}label:{
                    ZStack{
                        RoundedRectangle(cornerRadius: 10).strokeBorder().frame(width: 120,height: 50).foregroundColor(.white)
                        Text("Pay Now>").foregroundColor(.white).bold().font(.system(size: 20))
                    }
                }.offset(x:80)
            }.onAppear(perform: self.calculateTotalPrice)
           
           
        } .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
            
        
    }
    func calculateTotalPrice(){
        totalPrice = 0.00
        for i in 0..<cartItems.count{
            totalPrice += cartItems[i][2] as! Double
        }
        
    }
}

#Preview {
    Cart()
}
