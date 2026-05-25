//
//  PricingView.swift
//  Sciqus

import SwiftUI

struct PricingView: View {
    @State private var vm = PricingViewModel()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                tiersSection
                featuresSection
                ctaBanner
            }
        }
        .navigationTitle("Pricing")
        .navigationBarTitleDisplayMode(.inline)
    }

    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.75)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(Color.white.opacity(0.05)).frame(width: 180, height: 180).offset(x: 140, y: -30)
            VStack(alignment: .leading, spacing: 12) {
                Text("Explore The Pricing\nFor Your Organization")
                    .font(.system(size: 22, weight: .black)).foregroundColor(.white).lineSpacing(4)
                Text("Let our consultants suggest the perfect fitment to your requirement.")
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
        .frame(height: 240)
    }

    var tiersSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Choose Your Scale",
                          subtitle: "Tailored solutions for every size of organization.")
            VStack(spacing: 14) {
                ForEach(vm.tiers) { tier in
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            Image(systemName: tier.icon)
                                .font(.system(size: 20)).foregroundColor(.sciqusPurple)
                                .frame(width: 48, height: 48).background(Color.sciqusLight).cornerRadius(12)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(tier.title).font(.system(size: 15, weight: .bold)).foregroundColor(.primary)
                                Text(tier.subtitle).font(.system(size: 12)).foregroundColor(.secondary)
                            }
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(tier.benefits, id: \.self) { benefit in
                                HStack(alignment: .top, spacing: 10) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 13)).foregroundColor(.sciqusRed)
                                    Text(benefit).font(.system(size: 13)).foregroundColor(.primary)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                        Button(action: {}) {
                            Text("Get Custom Quote")
                                .font(.system(size: 13, weight: .bold)).foregroundColor(.white)
                                .frame(maxWidth: .infinity).padding(.vertical, 12)
                                .background(Color.sciqusPurple).cornerRadius(8)
                        }
                        .padding(.top, 4)
                    }
                    .padding(16)
                    .background(Color(.systemBackground)).cornerRadius(14)
                    .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
                }
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    var featuresSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Features Of The Portals",
                          subtitle: "See what's included across Customer, Employee, and Vendor portals.")
            Picker("Portal", selection: $vm.selectedPortalIndex) {
                ForEach(vm.portalTabs.indices, id: \.self) { i in
                    Text(vm.portalTabs[i]).tag(i)
                }
            }
            .pickerStyle(.segmented)
            VStack(spacing: 12) {
                ForEach(vm.featureGroups) { group in
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: group.icon).font(.system(size: 14)).foregroundColor(.sciqusPurple)
                            Text(group.category.uppercased())
                                .font(.system(size: 11, weight: .bold)).foregroundColor(.sciqusPurple)
                        }
                        VStack(alignment: .leading, spacing: 6) {
                            ForEach(vm.features(for: group), id: \.self) { item in
                                HStack(alignment: .top, spacing: 8) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 12)).foregroundColor(.sciqusRed)
                                    Text(item).font(.system(size: 13)).foregroundColor(.primary)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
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
    }

    var ctaBanner: some View {
        ZStack {
            LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.8)],
                           startPoint: .leading, endPoint: .trailing)
            VStack(spacing: 14) {
                Text("Not Sure Which Plan\nFits Your Needs?")
                    .font(.system(size: 20, weight: .black)).foregroundColor(.white)
                    .multilineTextAlignment(.center).lineSpacing(4)
                Text("Our consultants will help you find the perfect fitment.")
                    .font(.system(size: 12)).foregroundColor(.white.opacity(0.85)).multilineTextAlignment(.center)
                Button(action: {}) {
                    Text("Contact Us")
                        .font(.system(size: 13, weight: .bold)).foregroundColor(.sciqusPurple)
                        .padding(.horizontal, 28).padding(.vertical, 12)
                        .background(Color.white).cornerRadius(6)
                }
            }
            .padding(28)
        }
    }
}

#Preview { NavigationStack { PricingView() } }
