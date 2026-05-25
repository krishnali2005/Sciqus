//
//  PricingViewModel.swift
//  Sciqus

import SwiftUI
import Observation

struct PricingTier: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let benefits: [String]
}

struct PortalFeatureGroup: Identifiable {
    let id = UUID()
    let category: String
    let icon: String
    let customerFeatures: [String]
    let employeeFeatures: [String]
    let vendorFeatures: [String]
}

@Observable
final class PricingViewModel {

    var selectedPortalIndex = 0

    let portalTabs = ["Customer", "Employee", "Vendor"]

    let tiers: [PricingTier] = [
        PricingTier(title: "Large Enterprises", subtitle: "Self-Service Portals built for scale", icon: "building.2.fill",
                    benefits: ["Cost Optimization — automate routine tasks", "Revenue Enhancement — streamlined access drives sales", "Customer Satisfaction & Retention", "Strategic Data Utilization — actionable insights"]),
        PricingTier(title: "Small & Medium Businesses", subtitle: "Grow without growing overhead", icon: "building.fill",
                    benefits: ["Operational Efficiency — faster issue resolution", "Customer Acquisition & Engagement", "Scalability & Growth — handle growing volumes", "Market Competitiveness — meet modern expectations"])
    ]

    let featureGroups: [PortalFeatureGroup] = [
        PortalFeatureGroup(category: "Collaboration", icon: "person.3.fill",
                           customerFeatures: ["Quick Support", "Payment & Transaction Details", "My Documents", "Book Meetings", "Resource Library", "Training & Learning"],
                           employeeFeatures: ["Team and Project Sites", "My Apps", "My Documents", "Reimbursement Claims", "Internal Chat", "Training & Learning"],
                           vendorFeatures:   ["Manage Projects", "RFP/RFQ & Contracts", "Delivery Notes", "Invoice Submission", "Quick Chat", "Training & Learning"]),
        PortalFeatureGroup(category: "Communication", icon: "bubble.left.and.bubble.right.fill",
                           customerFeatures: ["FAQs", "View My Services", "Products & Services Catalogue", "Invoice Upload", "Policies & Procedures", "Important Alerts"],
                           employeeFeatures: ["Company Policies & Procedures", "Company News", "Industry News", "To-Do List", "Blogs", "Important Alerts"],
                           vendorFeatures:   ["Compliances and Policies", "Awards & Achievements", "Industry News", "To-Do List", "Resources", "Important Alerts"]),
        PortalFeatureGroup(category: "Engagement", icon: "heart.fill",
                           customerFeatures: ["Easy Customer Onboarding", "Customer Feedback", "Know My Account Team", "Customer Testimonials", "Special Offers", "Events"],
                           employeeFeatures: ["Internal Social Platform", "Birthdays & Anniversaries", "Awards & Recognition", "Organization Chart", "Articles", "CEO's Message"],
                           vendorFeatures:   ["Easy Vendor Onboarding", "Company News", "Industry News", "To-Do List", "Blogs", "Important Alerts"]),
        PortalFeatureGroup(category: "Integrations", icon: "link.circle.fill",
                           customerFeatures: ["Gmail, Outlook", "Google & Outlook Calendar", "Google Sheets, Excel, Docs", "On-Demand ERP/CRM Integration", "On-Demand HRMS Integration"],
                           employeeFeatures: ["Gmail, Outlook", "Google & Outlook Calendar", "Google Sheets, Excel, Docs", "On-Demand Legacy & ERP", "On-Demand SAP Integration"],
                           vendorFeatures:   ["Gmail, Outlook", "Google & Outlook Calendar", "Google Sheets, Excel, Docs", "On-Demand Legacy & ERP", "On-Demand SAP Integration"])
    ]

    func features(for group: PortalFeatureGroup) -> [String] {
        switch selectedPortalIndex {
        case 0: return group.customerFeatures
        case 1: return group.employeeFeatures
        default: return group.vendorFeatures
        }
    }
}
