//
//  BlogsViewModel.swift
//  Sciqus

import SwiftUI
import Observation

@Observable
final class BlogsViewModel {

    var selectedFilter = "All"
    var searchText = ""

    let allPosts   = allBlogPosts
    let filterTabs = ["All", "Customer Portal", "Employee Portal", "Vendor Portal", "App Studio"]

    var filteredPosts: [BlogPostFull] {
        allPosts.filter { post in
            let matchesFilter = selectedFilter == "All" || post.category == selectedFilter
            let matchesSearch = searchText.isEmpty || post.title.localizedCaseInsensitiveContains(searchText)
            return matchesFilter && matchesSearch
        }
    }

    func selectFilter(_ filter: String) {
        withAnimation { selectedFilter = filter }
    }

    func clearSearch() {
        searchText = ""
    }
}
