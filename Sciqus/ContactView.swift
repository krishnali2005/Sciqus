//
//  ContactView.swift
//  Sciqus

import SwiftUI

struct ContactView: View {
    @State private var vm = ContactViewModel()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                formSection
                officeSection
            }
        }
        .navigationTitle("Contact Us")
        .navigationBarTitleDisplayMode(.inline)
    }

    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.75)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(Color.white.opacity(0.05)).frame(width: 180, height: 180).offset(x: 140, y: -30)
            VStack(alignment: .leading, spacing: 12) {
                Text("Reach Out To Us")
                    .font(.system(size: 26, weight: .black)).foregroundColor(.white)
                Text("Thank you for visiting us. To explore synergies, let us know how we can help you achieve your business goals.")
                    .font(.system(size: 13)).foregroundColor(.white.opacity(0.85)).lineSpacing(4)
            }
            .padding(24).padding(.bottom, 8)
        }
        .frame(height: 220)
    }

    var formSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            SectionHeader(title: "Get In Touch",
                          subtitle: "Fill in your details and we'll get back to you shortly.")
            if vm.isSubmitted {
                VStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 48)).foregroundColor(.sciqusPurple)
                    Text("Thank You!")
                        .font(.system(size: 20, weight: .black)).foregroundColor(.primary)
                    Text("We've received your message and will be in touch soon.")
                        .font(.system(size: 13)).foregroundColor(.secondary).multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity).padding(32)
                .background(Color(.systemBackground)).cornerRadius(14)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
            } else {
                VStack(spacing: 14) {
                    ContactField(label: "Full Name *",    placeholder: "John Doe",           text: $vm.name)
                    ContactField(label: "Email *",        placeholder: "john@company.com",   text: $vm.email)
                        .keyboardType(.emailAddress).autocapitalization(.none)
                    ContactField(label: "Mobile Number *",placeholder: "+91 98765 43210",    text: $vm.mobile)
                        .keyboardType(.phonePad)
                    ContactField(label: "Company Name *", placeholder: "Acme Corp",          text: $vm.company)
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Country *").font(.system(size: 12, weight: .semibold)).foregroundColor(.secondary)
                        Picker("Country", selection: $vm.selectedCountry) {
                            ForEach(vm.countries, id: \.self) { Text($0) }
                        }
                        .pickerStyle(.menu).frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 14).padding(.vertical, 12)
                        .background(Color(.systemBackground)).cornerRadius(10)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(.systemGray4), lineWidth: 1))
                    }
                    ContactField(label: "City *",        placeholder: "Pune",               text: $vm.city)
                    ContactField(label: "Job Profile",   placeholder: "Account Manager",    text: $vm.jobProfile)
                    Button(action: { vm.submit() }) {
                        Text("Register Here")
                            .font(.system(size: 15, weight: .bold)).foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(.vertical, 14)
                            .background(vm.isFormValid ? Color.sciqusPurple : Color.sciqusPurple.opacity(0.4))
                            .cornerRadius(10)
                    }
                    .disabled(!vm.isFormValid)
                    .padding(.top, 4)
                }
                .padding(20)
                .background(Color(.systemBackground)).cornerRadius(14)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    var officeSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Our Offices",
                          subtitle: "We're present across India, USA, Canada, and Qatar.")
            HStack(spacing: 10) {
                ForEach(["🇮🇳 India", "🇺🇸 USA", "🇨🇦 Canada", "🇶🇦 Qatar"], id: \.self) { country in
                    Text(country)
                        .font(.system(size: 12, weight: .semibold)).foregroundColor(.sciqusPurple)
                        .padding(.horizontal, 12).padding(.vertical, 7)
                        .background(Color.sciqusLight).cornerRadius(20)
                }
            }
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 10) {
                    Image(systemName: "building.2.fill")
                        .font(.system(size: 18)).foregroundColor(.sciqusPurple)
                        .frame(width: 44, height: 44).background(Color.sciqusLight).cornerRadius(11)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Pune Office").font(.system(size: 15, weight: .bold)).foregroundColor(.primary)
                        Text("Headquarters").font(.system(size: 11)).foregroundColor(.secondary)
                    }
                }
                Text("Teerth Technospace, C Wing, 1st Floor,\nTeerth2Work, Bengaluru–Mumbai Highway,\nBaner, Pune – 411045, Maharashtra, India.")
                    .font(.system(size: 13)).foregroundColor(.secondary).lineSpacing(4)
                Divider()
                HStack(spacing: 6) {
                    Image(systemName: "envelope.fill").font(.system(size: 13)).foregroundColor(.sciqusPurple)
                    Text("info@sciqus.com").font(.system(size: 13, weight: .medium)).foregroundColor(.sciqusPurple)
                }
            }
            .padding(16)
            .background(Color(.systemBackground)).cornerRadius(14)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
        .padding(20)
    }
}

struct ContactField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).font(.system(size: 12, weight: .semibold)).foregroundColor(.secondary)
            TextField(placeholder, text: $text)
                .font(.system(size: 14))
                .padding(.horizontal, 14).padding(.vertical, 12)
                .background(Color(.systemBackground)).cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(.systemGray4), lineWidth: 1))
        }
    }
}

#Preview { NavigationStack { ContactView() } }
