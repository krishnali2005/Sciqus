//
//  AboutView.swift
//  Sciqus

import SwiftUI

struct AboutView: View {
    @State private var vm = AboutViewModel()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                missionSection
                impactSection
                valuesSection
                ctaBanner
            }
        }
        .navigationTitle("About Us")
        .navigationBarTitleDisplayMode(.inline)
    }

    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.75)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(Color.white.opacity(0.05)).frame(width: 200, height: 200).offset(x: 140, y: -40)
            VStack(alignment: .leading, spacing: 12) {
                Text("Building Your Organization's\nStrong Ecosystem")
                    .font(.system(size: 22, weight: .black)).foregroundColor(.white).lineSpacing(4)
                Text("Nurturing the symbiotic relationship between employees, customers, and vendors fosters exponential expansion and market dominance.")
                    .font(.system(size: 13)).foregroundColor(.white.opacity(0.85)).lineSpacing(4)
                Button(action: {}) {
                    Text("Contact Us")
                        .font(.system(size: 13, weight: .bold)).foregroundColor(.sciqusPurple)
                        .padding(.horizontal, 24).padding(.vertical, 10)
                        .background(Color.white).cornerRadius(6)
                }
            }
            .padding(24).padding(.bottom, 8)
        }
        .frame(height: 280)
    }

    var missionSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Reinforce Critical Pillars",
                          subtitle: "The triumvirate of employees, customers, and vendors forms the bedrock for sustainable growth.")
            HStack(spacing: 12) {
                ForEach([("person.fill", "Employees"), ("person.crop.circle.fill", "Customers"), ("shippingbox.fill", "Vendors")], id: \.1) { item in
                    VStack(spacing: 8) {
                        Image(systemName: item.0)
                            .font(.system(size: 24)).foregroundColor(.sciqusPurple)
                            .frame(width: 56, height: 56).background(Color.sciqusLight).cornerRadius(14)
                        Text(item.1).font(.system(size: 12, weight: .semibold)).foregroundColor(.primary)
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 16)
                    .background(Color(.systemBackground)).cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.04), radius: 6, x: 0, y: 2)
                }
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    var impactSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Our Impact In The World",
                          subtitle: "How Sciqus portals improve the lives of everyone in your ecosystem.")
            Picker("Impact", selection: $vm.selectedImpactIndex) {
                ForEach(vm.impactTabs.indices, id: \.self) { i in
                    Text(vm.impactTabs[i]).tag(i)
                }
            }
            .pickerStyle(.segmented)
            VStack(spacing: 10) {
                ForEach(vm.currentImpact) { item in
                    HStack(alignment: .top, spacing: 14) {
                        Image(systemName: item.icon)
                            .font(.system(size: 16)).foregroundColor(.sciqusPurple)
                            .frame(width: 40, height: 40).background(Color.sciqusLight).cornerRadius(10)
                        VStack(alignment: .leading, spacing: 3) {
                            Text(item.title).font(.system(size: 14, weight: .bold)).foregroundColor(.primary)
                            Text(item.description).font(.system(size: 12)).foregroundColor(.secondary)
                                .lineSpacing(3).fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(14).frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground)).cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.04), radius: 6, x: 0, y: 2)
                }
            }
        }
        .padding(20)
    }

    var valuesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Our Values Define Us",
                          subtitle: "The principles that guide every decision we make.")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(vm.companyValues) { value in
                    VStack(alignment: .leading, spacing: 10) {
                        Image(systemName: value.icon)
                            .font(.system(size: 20)).foregroundColor(value.color)
                            .frame(width: 44, height: 44).background(value.color.opacity(0.1)).cornerRadius(11)
                        Text(value.title).font(.system(size: 13, weight: .black)).foregroundColor(.primary)
                        VStack(alignment: .leading, spacing: 3) {
                            ForEach(value.keywords, id: \.self) { kw in
                                Text("· \(kw)").font(.system(size: 11)).foregroundColor(.secondary)
                            }
                        }
                    }
                    .padding(14).frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground)).cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.04), radius: 6, x: 0, y: 2)
                }
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    var ctaBanner: some View {
        ZStack {
            LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.8)],
                           startPoint: .leading, endPoint: .trailing)
            VStack(spacing: 14) {
                Text("Want to Know More\nAbout Sciqus?")
                    .font(.system(size: 20, weight: .black)).foregroundColor(.white)
                    .multilineTextAlignment(.center).lineSpacing(4)
                Button(action: {}) {
                    Text("Get In Touch")
                        .font(.system(size: 13, weight: .bold)).foregroundColor(.sciqusPurple)
                        .padding(.horizontal, 28).padding(.vertical, 12)
                        .background(Color.white).cornerRadius(6)
                }
            }
            .padding(28)
        }
    }
}

#Preview { NavigationStack { AboutView() } }
