//
//  ContentView.swift
//  ConvertifY
//
//  Created by Sneha Tyagi on 05/01/26.
//

import SwiftUI

struct ContentView: View {
    @State private var distanceToConvert = 0.0
    @State private var selectedUnit = 0
    @State private var convertedUnit = 1
    let unitNames = ["mt","Km"]
    
    var convertedDistance: Double {
        let value = distanceToConvert
        
        if selectedUnit == 0 && convertedUnit == 0{
            return value
        } else if selectedUnit == 1 && convertedUnit == 0{
            return value * 1000
        } else if selectedUnit == 0 && convertedUnit == 1 {
            return value / 1000
        } else {
            return value
        }
    }
    
    var body: some View {
        Form {
            Section("Unit To Convert From"){
                TextField("Distance", value: $distanceToConvert, format: .number)
                Picker("Selected Unit", selection: $selectedUnit){
                    ForEach(0...unitNames.count - 1, id: \.self){ index in
                        Text(unitNames[index])
                    }
                   
                }
                .pickerStyle(.segmented)
            }
            
            Section("Unit To Convert To"){
                Picker("Selected Units", selection: $convertedUnit){
                    ForEach(0...unitNames.count - 1, id: \.self){ index in
                        Text(unitNames[index])
                    }
                    
                }
                .pickerStyle(.segmented)
            }
            
            Section("Converted Distance") {
                Text(convertedDistance, format: .number)
            }
        
            
        }
    }
}

#Preview {
    ContentView()
}
