//
//  ContentView.swift
//  grocerApp
//
//  Created by kawika on 10/12/25.
//

import SwiftUI

struct ContentView: View {
    @State var changeScreen = false
    var body: some View {
          NavigationStack{
              VStack(spacing: 50, ){
                  Image("avocado").resizable().scaledToFit().frame(width: 300, height: 300)
                  Text("We deliver\n grocery at your\n doorstep").font(.system(size: 42,weight: .bold,design: .rounded)).multilineTextAlignment(.center)
                  Text("Groccerr gives you fresh vegetables and fruits,\n Order fresh at groccerr ").multilineTextAlignment(.center).foregroundColor(.gray)
                  Button(){
                      changeScreen = true
                  }label: {
                      ZStack{
                          RoundedRectangle(cornerRadius: 50)
                          Text("Get Started").foregroundColor(.white).bold()
                      }
                  }.frame(width: 200,height: 70).foregroundColor(.purple)
              } .frame(maxWidth: .infinity, maxHeight: .infinity)
                  .background(Color.white)
                  .navigationDestination(isPresented:$changeScreen){
                  Shop()
              }
            
          }

    }
}

#Preview {
    ContentView()
}
