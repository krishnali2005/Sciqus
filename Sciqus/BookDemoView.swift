//
//  BookDemoView.swift
//  Sciqus

import SwiftUI

struct BookDemoView: View {
    @State private var vm = BookDemoViewModel()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                formSection
                whyDemoSection
            }
        }
        .navigationTitle("Book A Demo")
        .navigationBarTitleDisplayMode(.inline)
    }

    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.75)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(Color.white.opacity(0.06)).frame(width: 200, height: 200).offset(x: 140, y: -40)
            Circle().fill(Color.sciqusRed.opacity(0.15)).frame(width: 120, height: 120).offset(x: -40, y: 60)
            VStack(alignment: .leading, spacing: 12) {
                Text("Book A Demo")
                    .font(.system(size: 28, weight: .black)).foregroundColor(.white)
                Text("We offer our years of expertise in developing and delivering Apps and Corporate Portals for small to large businesses.")
                    .font(.system(size: 13)).foregroundColor(.white.opacity(0.85)).lineSpacing(4)
            }
            .padding(24).padding(.bottom, 8)
        }
        .frame(height: 220)
    }

    var formSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            SectionHeader(title: "Let's Connect",
                          subtitle: "Fill in your details and we'll schedule a personalised walkthrough.")
            if vm.isSubmitted {
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 52)).foregroundColor(.sciqusPurple)
                    Text("Demo Booked!")
                        .font(.system(size: 22, weight: .black)).foregroundColor(.primary)
                    Text("We'll reach out shortly to confirm your demo slot.")
                        .font(.system(size: 13)).foregroundColor(.secondary).multilineTextAlignment(.center).lineSpacing(4)
                }
                .frame(maxWidth: .infinity).padding(36)
                .background(Color(.systemBackground)).cornerRadius(16)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
            } else {
                VStack(spacing: 14) {
                    ContactField(label: "Name *",       placeholder: "Your full name",    text: $vm.name)
                    ContactField(label: "Email *",      placeholder: "you@company.com",   text: $vm.email)
                        .keyboardType(.emailAddress).autocapitalization(.none)
                    ContactField(label: "Mobile No.",   placeholder: "+91 98765 43210",   text: $vm.mobile)
                        .keyboardType(.phonePad)
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Inquiry For *").font(.system(size: 12, weight: .semibold)).foregroundColor(.secondary)
                        Picker("Inquiry For", selection: $vm.selectedInquiry) {
                            ForEach(vm.inquiryOptions, id: \.self) { Text($0) }
                        }
                        .pickerStyle(.menu).frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 14).padding(.vertical, 12)
                        .background(Color(.systemBackground)).cornerRadius(10)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(.systemGray4), lineWidth: 1))
                    }
                    Button(action: { vm.submit() }) {
                        Text("Submit")
                            .font(.system(size: 15, weight: .bold)).foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(.vertical, 14)
                            .background(vm.isFormValid ? Color.sciqusPurple : Color.sciqusPurple.opacity(0.4))
                            .cornerRadius(10)
                    }
                    .disabled(!vm.isFormValid).padding(.top, 4)
                }
                .padding(20)
                .background(Color(.systemBackground)).cornerRadius(16)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    var whyDemoSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "What We'll Cover",
                          subtitle: "A focused session tailored to your business needs.")
            VStack(spacing: 10) {
                ForEach([
                    ("scope",                    "Your Business Goals",                "We listen first — understanding your challenges and objectives before showing anything."),
                    ("play.rectangle.fill",      "Walkthrough of Our Apps & Portals",  "A live demo of AMS, Employee Portal, and Vendor Portal tailored to your industry."),
                    ("star.fill",                "Our Expertise in Digital Experiences","10+ years building self-service portals for enterprises across industries."),
                    ("person.crop.rectangle.fill","User Journey Design",               "See how your customers, employees, and vendors will actually experience the product.")
                ], id: \.1) { item in
                    HStack(alignment: .top, spacing: 14) {
                        Image(systemName: item.0)
                            .font(.system(size: 16)).foregroundColor(.sciqusPurple)
                            .frame(width: 42, height: 42).background(Color.sciqusLight).cornerRadius(11)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.1).font(.system(size: 14, weight: .bold)).foregroundColor(.primary)
                            Text(item.2).font(.system(size: 12)).foregroundColor(.secondary)
                                .lineSpacing(3).fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground)).cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.04), radius: 6, x: 0, y: 2)
                }
            }
        }
        .padding(20)
    }
}

#Preview { NavigationStack { BookDemoView() } }
