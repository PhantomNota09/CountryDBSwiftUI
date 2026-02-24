//
//  CountryViewModel.swift
//  CountryDBSwiftUI
//
//  Created by Surya Rayala on 2/23/26.
//

import Foundation

protocol CountryViewModeling: Observable {

    var filteredCountries: [CountryModel] { get }
    
    func loadCountries() async
}

@Observable
class CountryViewModel: CountryViewModeling {
    
    var countries: [CountryModel] = []
    var isLoading = false
    var searchText = ""
    
    private let networkManager: NetworkManaging
    
    init(networkManager: NetworkManaging = NetworkManager()) {
        self.networkManager = networkManager
    }
    
    var filteredCountries: [CountryModel] {
        if searchText.isEmpty {
            return countries
        } else {
            return countries.filter { country in
                (country.name?.localizedCaseInsensitiveContains(searchText) ?? false) ||
                (country.capital?.localizedCaseInsensitiveContains(searchText) ?? false)
            }
        }
    }
    
    func loadCountries() async {
        isLoading = true
        countries = await networkManager.fetchCountries()
        isLoading = false
    }
}
