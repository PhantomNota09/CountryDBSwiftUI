//
//  NetworkManager.swift
//  CountryDBSwiftUI
//
//  Created by Surya Rayala on 2/23/26.
//

import Foundation

protocol NetworkManaging {
    func fetchCountries() async -> [CountryModel]
}

class NetworkManager: NetworkManaging {
    
    func fetchCountries() async -> [CountryModel] {
        
        guard let url = URL(string: Server.apiURL.rawValue) else {
            print("Invalid URL")
            return []
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let countries = try JSONDecoder().decode([CountryModel].self, from: data)
            return countries
        } catch {
            print("Error: \(error)")
            return []
        }
    }
}
