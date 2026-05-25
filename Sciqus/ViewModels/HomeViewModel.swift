//
//  HomeViewModel.swift
//  Sciqus

import SwiftUI
import Observation

@Observable
final class HomeViewModel {

    // MARK: - Navigation State
    var navPath = NavigationPath()
    var isMenuOpen = false

    // MARK: - UI State
    var heroPage = 0
    var selectedIndustryIndex = 0

    // MARK: - Read-only Data
    let slides       = heroSlides
    let valueProps   = homeValueProps
    let features     = homeFeatures
    let industries   = homeIndustries
    let blogPosts    = homeBlogPosts
    let integrations = appIntegrations

    // MARK: - Computed
    var selectedIndustry: Industry { industries[selectedIndustryIndex] }

    var selectedIndustryDestination: AppDestination {
        let map: [AppDestination] = [
            .industryIT, .industryManufacturing, .industryRetail,
            .industryFashion, .industryFoodBeverages
        ]
        return map[selectedIndustryIndex]
    }

    // MARK: - Intents
    func navigate(to destination: AppDestination) {
        navPath.append(destination)
    }

    func openMenu() {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
            isMenuOpen = true
        }
    }

    func closeMenu() {
        withAnimation(.spring(response: 0.3)) {
            isMenuOpen = false
        }
    }

    func navigateFromMenu(to destination: AppDestination) {
        closeMenu()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
            self?.navPath.append(destination)
        }
    }

    func selectIndustry(_ index: Int) {
        withAnimation { selectedIndustryIndex = index }
    }
}
