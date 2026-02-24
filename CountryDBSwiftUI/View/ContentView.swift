//
//  ContentView.swift
//  CountryDBSwiftUI
//
//  Created by Surya Rayala on 2/23/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var viewModel = CountryViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.filteredCountries, id: \.code) { country in
                VStack(alignment: .leading) {
                    HStack {
                        Text((country.name ?? "Unknown") + ", " + (country.region ?? "No region"))
                            .font(.headline)
                        
                        Spacer()
                        
                        Text(country.code ?? "No code")
                            .font(.headline)
                    }
                    
                    Text(country.capital ?? "No capital")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Country List")
            .searchable(text: $viewModel.searchText, prompt: "Search countries")
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                }
            }
            .task {
                await viewModel.loadCountries()
            }
        }
    }
}
