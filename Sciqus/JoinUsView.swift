//
//  JoinUsView.swift
//  Sciqus

import SwiftUI

struct JoinUsView: View {
    @State private var vm = JoinUsViewModel()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                cultureSection
                rolesSection
                ctaBanner
            }
        }
        .navigationTitle("Join Us")
        .navigationBarTitleDisplayMode(.inline)
    }

    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.75)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(Color.white.opacity(0.05)).frame(width: 200, height: 200).offset(x: 140, y: -40)
            Circle().fill(Color.sciqusRed.opacity(0.15)).frame(width: 120, height: 120).offset(x: -40, y: 60)
            VStack(alignment: .leading, spacing: 12) {
                Text("Make An Impact To The World")
                    .font(.system(size: 22, weight: .black)).foregroundColor(.white).lineSpacing(4)
                Text("Be a part of innovation-driven products that transform how organizations work.")
                    .font(.system(size: 13)).foregroundColor(.white.opacity(0.85)).lineSpacing(4)
            }
            .padding(24).padding(.bottom, 8)
        }
        .frame(height: 260)
    }

    var cultureSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Our Culture",
                          subtitle: "The environment we've built for everyone who joins us.")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(vm.cultureValues) { value in
                    VStack(alignment: .leading, spacing: 10) {
                        Image(systemName: value.icon)
                            .font(.system(size: 20)).foregroundColor(value.color)
                            .frame(width: 44, height: 44).background(value.color.opacity(0.1)).cornerRadius(11)
                        Text(value.title)
                            .font(.system(size: 12, weight: .black)).foregroundColor(.primary)
                            .fixedSize(horizontal: false, vertical: true)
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

    var rolesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Open Roles", subtitle: "Find your place in our growing team.")
            VStack(spacing: 10) {
                ForEach(vm.openRoles) { role in
                    VStack(alignment: .leading, spacing: 0) {
                        Button(action: { vm.toggleRole(role.id) }) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(role.title)
                                        .font(.system(size: 14, weight: .bold)).foregroundColor(.primary)
                                        .multilineTextAlignment(.leading)
                                    Label(role.experience + " experience", systemImage: "clock.fill")
                                        .font(.system(size: 11)).foregroundColor(.secondary)
                                }
                                Spacer()
                                Image(systemName: vm.isExpanded(role.id) ? "chevron.up" : "chevron.down")
                                    .font(.system(size: 12, weight: .semibold)).foregroundColor(.sciqusPurple)
                            }
                            .padding(16)
                        }
                        if vm.isExpanded(role.id) {
                            Divider().padding(.horizontal, 16)
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(role.requirements, id: \.self) { req in
                                    HStack(alignment: .top, spacing: 8) {
                                        Image(systemName: "checkmark.circle.fill")
                                            .font(.system(size: 12)).foregroundColor(.sciqusRed)
                                        Text(req).font(.system(size: 13)).foregroundColor(.primary)
                                            .fixedSize(horizontal: false, vertical: true)
                                    }
                                }
                                Button(action: {}) {
                                    Text("Apply Now")
                                        .font(.system(size: 13, weight: .bold)).foregroundColor(.white)
                                        .frame(maxWidth: .infinity).padding(.vertical, 11)
                                        .background(Color.sciqusPurple).cornerRadius(8)
                                }
                                .padding(.top, 4)
                            }
                            .padding(16)
                        }
                    }
                    .background(Color(.systemBackground)).cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 2)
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
                Text("Don't See Your Role?\nWe'd Still Love to Hear From You.")
                    .font(.system(size: 18, weight: .black)).foregroundColor(.white)
                    .multilineTextAlignment(.center).lineSpacing(4)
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

#Preview { NavigationStack { JoinUsView() } }
