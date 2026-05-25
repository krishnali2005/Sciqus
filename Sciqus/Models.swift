//
//  Models.swift
//  Sciqus
//
//  All data models shared across the app.

import SwiftUI

// MARK: - Brand Colors

extension Color {
    static let sciqusPurple = Color(red: 74/255, green: 46/255, blue: 128/255)
    static let sciqusRed    = Color(red: 229/255, green: 0/255,   blue: 0/255)
    static let sciqusLight  = Color(red: 245/255, green: 243/255, blue: 252/255)
}

// MARK: - Core Models

struct Feature: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
}

struct Industry: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let bullets: [String]
}

struct BlogPost: Identifiable {
    let id = UUID()
    let title: String
    let tag: String
}

struct BlogPostFull: Identifiable {
    let id = UUID()
    let title: String
    let excerpt: String
    let category: String
    let tag: String
    let readTime: String
}

extension BlogPostFull: Hashable {
    static func == (lhs: BlogPostFull, rhs: BlogPostFull) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

struct IndustrySolution {
    let name: String
    let tagline: String
    let overview: String
    let accentColor: Color
    let icon: String
    let vendorTitle: String
    let vendorDesc: String
    let vendorBenefits: [String]
    let vendorBenefitIcons: [String]
    let customerTitle: String
    let customerDesc: String
    let customerBenefits: [String]
    let customerBenefitIcons: [String]
    let employeeTitle: String
    let employeeDesc: String
    let employeeBenefits: [String]
    let employeeBenefitIcons: [String]
    let departments: [String]
    let relatedBlogs: [(title: String, tag: String)]
}

// MARK: - Navigation

enum AppDestination: Hashable {
    case ams
    case employeePortal
    case vendorPortal
    case pricing
    case about
    case joinUs
    case contact
    case blogs
    case bookDemo
    case industryIT
    case industryManufacturing
    case industryRetail
    case industryFashion
    case industryFoodBeverages
    case blogDetail(BlogPostFull)
}
