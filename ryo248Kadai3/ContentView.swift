//
//  ContentView.swift
//  ryo248Kadai3
//
//  Created by Ryo Nishi on 2025/09/28.
//

import SwiftUI

struct ContentView: View {
    @State private var number1 = ""
    @State private var number2 = ""
    
    @State private var toggle1 = false
    @State private var toggle2 = false
    
    @State private var n1: Int? = nil
    @State private var n2: Int? = nil
    
    @State private var resultNum: Int? = nil
    
    var body: some View {
        VStack {
            HStack {
                TextField("", text: $number1)
                    .textFieldStyle(.roundedBorder)
                    .frame(width:150)
                    .padding()

                TextField("", text: $number2)
                    .textFieldStyle(.roundedBorder)
                    .frame(width:150)
                    .padding()
            }
            
            HStack {
                // トグル左
                Text("＋")
                Toggle("", isOn: $toggle1)
                    .labelsHidden()
                Text("−")
                // トグル右
                Text("＋")
                Toggle("", isOn: $toggle2)
                    .labelsHidden()
                Text("−")
            }
            
            Button("Button") {
                let num1 = Int(number1) ?? 0
                let num2 = Int(number2) ?? 0
                

                switch (toggle1, toggle2) {
                case (true, true):
                    n1 = -num1
                    n2 = -num2
                case (true, false):
                    n1 = -num1
                    n2 = num2
                case (false, true):
                    n1 = num1
                    n2 = -num2
                case (false, false):
                    n1 = num1
                    n2 = num2
                }
                
                if let n1, let n2 {
                    resultNum = n1 + n2
                } else {
                    resultNum = nil
                }
            }
            
            HStack {
                Text(n1.map { "\($0)" } ?? "")
                    .frame(width: 120)
                    .padding()
                    .border(Color.gray)

                Text("＋")

                Text(n2.map { "\($0)" } ?? "")
                    .frame(width: 120)
                    .padding()
                    .border(Color.gray)
            }
            
            // 計算結果の表示
            if let resultNum {
                Text("\(resultNum)")
                    .font(.title)
                    .bold()
                    .padding()
            }
        }
    }
}
    
#Preview {
    ContentView()
}
