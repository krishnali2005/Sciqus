//
//  ContactViewModel.swift
//  Sciqus

import SwiftUI
import Observation

@Observable
final class ContactViewModel {

    var name = ""
    var email = ""
    var mobile = ""
    var company = ""
    var city = ""
    var jobProfile = ""
    var selectedCountry = "India"
    var isSubmitted = false

    let countries = ["India", "USA", "Canada", "Qatar", "Other"]

    var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !email.trimmingCharacters(in: .whitespaces).isEmpty &&
        email.contains("@") &&
        !mobile.trimmingCharacters(in: .whitespaces).isEmpty &&
        !company.trimmingCharacters(in: .whitespaces).isEmpty &&
        !city.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func submit() {
        guard isFormValid else { return }
        withAnimation(.spring(response: 0.4)) {
            isSubmitted = true
        }
    }
}
