//
//  JoinUsViewModel.swift
//  Sciqus

import SwiftUI
import Observation

struct CultureValue: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let keywords: [String]
    let color: Color
}

struct JobRole: Identifiable {
    let id = UUID()
    let title: String
    let experience: String
    let requirements: [String]
}

@Observable
final class JoinUsViewModel {

    var expandedRoleID: UUID? = nil

    let cultureValues: [CultureValue] = [
        CultureValue(title: "INCLUSIVE",              icon: "person.3.fill",      keywords: ["Collaborative", "Respectful", "Diverse", "Equitable", "Supportive"],           color: Color.sciqusPurple),
        CultureValue(title: "OWNERSHIP",              icon: "key.fill",           keywords: ["Accountable", "Proactive", "Empowered", "Responsible", "Entrepreneurial"],     color: Color.sciqusRed),
        CultureValue(title: "LEARNING & DEVELOPMENT", icon: "graduationcap.fill", keywords: ["Empowering", "Growth-oriented", "Innovative", "Skill-enhancing", "Knowledge-driven"], color: Color(red: 0.18, green: 0.38, blue: 0.62)),
        CultureValue(title: "SPEED",                  icon: "bolt.fill",          keywords: ["Agile", "Efficient", "Rapid", "Adaptive", "Dynamic"],                          color: Color(red: 0.12, green: 0.52, blue: 0.44))
    ]

    let openRoles: [JobRole] = [
        JobRole(title: "Assistant Manager – Business Development", experience: "0–2 years",
                requirements: ["Experience in Sales activities", "Passion for sales", "Excellent communication skills"]),
        JobRole(title: "Lead Generation Executive", experience: "0–2 years",
                requirements: ["Experience in lead generation", "Bachelor's or Master's in Business or related field", "Excellent communication skills"]),
        JobRole(title: "Digital Marketing Executive", experience: "0–2 years",
                requirements: ["Experience in Digital Marketing", "Strong understanding of SEO", "Knowledge of social media marketing channels"]),
        JobRole(title: "Mobile App Developer", experience: "1–3 years",
                requirements: ["Hybrid mobile app development experience", "Hands-on experience with APIs", "Good sense of UI design and development"])
    ]

    func toggleRole(_ id: UUID) {
        withAnimation(.spring(response: 0.3)) {
            expandedRoleID = expandedRoleID == id ? nil : id
        }
    }

    func isExpanded(_ id: UUID) -> Bool {
        expandedRoleID == id
    }
}
