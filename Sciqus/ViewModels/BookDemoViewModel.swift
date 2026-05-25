//
//  BookDemoViewModel.swift
//  Sciqus

import SwiftUI
import Observation

@Observable
final class BookDemoViewModel {

    var name = ""
    var email = ""
    var mobile = ""
    var selectedInquiry = "AMS"
    var isSubmitted = false

    let inquiryOptions = [
        "AMS", "Employee Portal", "Vendor Portal",
        "IT / ITES", "Manufacturing", "Retail",
        "Fashion", "Food & Beverages", "General"
    ]

    var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !email.trimmingCharacters(in: .whitespaces).isEmpty &&
        email.contains("@")
    }

    func submit() {
        guard isFormValid else { return }
        withAnimation(.spring(response: 0.4)) {
            isSubmitted = true
        }
    }
}
