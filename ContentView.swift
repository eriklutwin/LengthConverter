//
//  ContentView.swift
//  LengthConverter
//
//  Created by Erik Lutwin on 10/28/25.
//
// Users chose meters, kilometers, feet, yards or miles

import SwiftUI

struct ContentView: View {
    @State private var amount: Double = 0.0
    @State private var startingUnit: String = "m"
    @State private var targetUnit: String = "km"
    @FocusState private var amountIsFocused: Bool
    let units = ["m", "km", "ft", "Miles"]
    
    var convertedValue: Double {
        
        if startingUnit == targetUnit { return amount}
        else {

        switch (startingUnit,targetUnit) {
        case("m", "km"):
            return amount / 1000
        case("km", "m"):
            return amount * 1000
        case ("m", "ft"):
            return amount / 0.3048
        case ("ft", "m"):
            return amount * 0.3048
        case ("m", "Miles"):
            return amount / 1609.34
        case ("Miles", "m"):
            return amount * 1609.34
        case("Miles","km"):
            return amount / 1.60934
        case("km","Miles"):
            return amount * 1.60934
        case("km", "ft"):
            return amount / 0.000328084
        case("ft", "km"):
            return amount * 0.000328084
        case("ft", "Miles"):
            return amount / 5280
        case("Miles", "ft"):
            return amount * 5280
            
        default:
            return 0
            
        }
        }
    }
    var body: some View {
        NavigationStack {
            
            Form {
                Section("How long is it?") {
                    TextField("Amount:", value: $amount, format: .number).keyboardType( .decimalPad).focused($amountIsFocused)
                    Picker("Units", selection: $startingUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }.pickerStyle(SegmentedPickerStyle())
                }
                
                Section("Convert to") {
                    Picker("Units", selection: $targetUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }.pickerStyle(SegmentedPickerStyle())
                
                    Section("Converted Value") {
                        Text("\(convertedValue)  \(targetUnit)")
                    }
                }
            }
            .navigationTitle(Text("Length Converter"))
        }
    }
}


#Preview {
    ContentView()
}
