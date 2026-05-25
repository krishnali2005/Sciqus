//
//  AboutViewModel.swift
//  Sciqus

import SwiftUI
import Observation

struct ImpactItem: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
}

struct CompanyValue: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let keywords: [String]
    let color: Color
}

@Observable
final class AboutViewModel {

    var selectedImpactIndex = 0

    let impactTabs = ["Employees", "Customers", "Vendors"]

    let employeeImpact: [ImpactItem] = [
        ImpactItem(icon: "heart.fill",          title: "Reduced Stress",            description: "Streamlined communication and easy access to resources minimize work-related stress."),
        ImpactItem(icon: "cross.circle.fill",   title: "Improved Health",           description: "Access to health and wellness programs promotes better physical and mental health."),
        ImpactItem(icon: "equal.circle.fill",   title: "Enhanced Work-Life Balance",description: "Strong collaboration and flexibility of remote work support a better balance."),
        ImpactItem(icon: "chart.bar.fill",      title: "Career Growth",             description: "Internal learning and training opportunities for career development lead to job satisfaction."),
        ImpactItem(icon: "banknote.fill",       title: "Financial Well-being",      description: "Access to benefits and financial planning tools can improve overall financial health.")
    ]

    let customerImpact: [ImpactItem] = [
        ImpactItem(icon: "book.fill",               title: "Access to Information", description: "Easy access to FAQs, tutorials, and support articles empowers customers to solve problems independently."),
        ImpactItem(icon: "heart.fill",              title: "Reduced Stress",        description: "Simplifies problem resolution and reduces the frustration associated with customer service issues."),
        ImpactItem(icon: "person.crop.circle.fill", title: "Improved Well-being",   description: "By reducing stress, saving time, and providing valuable resources, portals contribute to better overall well-being."),
        ImpactItem(icon: "bolt.fill",               title: "Quick Resolutions",     description: "Streamlines communication with the company, resulting in quicker issue resolution."),
        ImpactItem(icon: "clock.fill",              title: "Convenience",           description: "Provides 24/7 access to account information, orders, and services, saving time and effort.")
    ]

    let vendorImpact: [ImpactItem] = [
        ImpactItem(icon: "banknote.fill",       title: "Financial Stability",                description: "Helps vendors track sales, payments, and performance, contributing to better financial planning."),
        ImpactItem(icon: "tray.full.fill",      title: "Improved Organization",              description: "Centralizes all business-related information and documents, helping vendors stay organized."),
        ImpactItem(icon: "heart.fill",          title: "Reduced Stress",                     description: "Simplifies business operations and communication with the company, leading to lower stress levels."),
        ImpactItem(icon: "hand.raised.fill",    title: "Self-Empowerment",                   description: "Provides vendors with tools and resources to manage their business independently."),
        ImpactItem(icon: "person.2.fill",       title: "Improved Professional Relationships",description: "Enhances vendor relationships through better communication and transparency.")
    ]

    let companyValues: [CompanyValue] = [
        CompanyValue(title: "INNOVATIVE",  icon: "lightbulb.fill",        keywords: ["Creative", "Forward-thinking", "Pioneering", "Visionary", "Transformative"],   color: Color.sciqusPurple),
        CompanyValue(title: "PASSIONATE",  icon: "flame.fill",            keywords: ["Dedicated", "Enthusiastic", "Driven", "Committed", "Energetic"],               color: Color.sciqusRed),
        CompanyValue(title: "TRANSPARENT", icon: "eye.fill",              keywords: ["Ethical", "Reliable", "Trustworthy", "Dependable", "Conscientious"],           color: Color(red: 0.18, green: 0.38, blue: 0.62)),
        CompanyValue(title: "RESPONSIBLE", icon: "checkmark.shield.fill", keywords: ["Ethical", "Reliable", "Trustworthy", "Dependable", "Diligent"],                color: Color(red: 0.12, green: 0.52, blue: 0.44))
    ]

    var currentImpact: [ImpactItem] {
        switch selectedImpactIndex {
        case 0: return employeeImpact
        case 1: return customerImpact
        default: return vendorImpact
        }
    }
}
