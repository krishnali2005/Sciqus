//
//  IndustrySolutionView.swift
//  Sciqus

import SwiftUI

struct IndustrySolutionView: View {
    @State private var vm: IndustrySolutionViewModel

    init(solution: IndustrySolution) {
        _vm = State(wrappedValue: IndustrySolutionViewModel(solution: solution))
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                overviewSection
                portalSection
                departmentsSection
                relatedBlogsSection
                ctaBanner
            }
        }
        .navigationTitle(vm.solution.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [vm.solution.accentColor, vm.solution.accentColor.opacity(0.72)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(Color.white.opacity(0.06)).frame(width: 200, height: 200).offset(x: 140, y: -40)
            Circle().fill(Color.white.opacity(0.04)).frame(width: 120, height: 120).offset(x: -40, y: 60)
            VStack(alignment: .leading, spacing: 14) {
                Label("SOLUTIONS · \(vm.solution.name.uppercased())", systemImage: vm.solution.icon)
                    .font(.system(size: 11, weight: .bold)).foregroundColor(.white.opacity(0.7))
                Text("Self-Service Portals For \(vm.solution.name) Industry")
                    .font(.system(size: 22, weight: .black)).foregroundColor(.white).lineSpacing(4)
                Text(vm.solution.tagline)
                    .font(.system(size: 13)).foregroundColor(.white.opacity(0.85)).lineSpacing(4)
                HStack(spacing: 12) {
                    NavigationLink(value: AppDestination.bookDemo) {
                        Text("Book A Demo")
                            .font(.system(size: 13, weight: .bold)).foregroundColor(vm.solution.accentColor)
                            .padding(.horizontal, 20).padding(.vertical, 10)
                            .background(Color.white).cornerRadius(6)
                    }
                    Button(action: {}) {
                        HStack(spacing: 6) {
                            Image(systemName: "play.circle.fill")
                            Text("Watch Video")
                        }
                        .font(.system(size: 13, weight: .semibold)).foregroundColor(.white)
                    }
                }
            }
            .padding(24).padding(.bottom, 8)
        }
        .frame(height: 300)
    }

    var overviewSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Self-Service Portals For \(vm.solution.name) Companies",
                          subtitle: vm.solution.overview)
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    var portalSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Key Benefits By Portal",
                          subtitle: "Explore how each portal type transforms your \(vm.solution.name.lowercased()) operations.")
            Picker("Portal", selection: $vm.selectedPortalIndex) {
                ForEach(vm.portalTabs.indices, id: \.self) { i in
                    Text(vm.portalTabs[i]).tag(i)
                }
            }
            .pickerStyle(.segmented)
            portalDetailCard
        }
        .padding(20)
    }

    @ViewBuilder
    private var portalDetailCard: some View {
        let benefits = vm.portalBenefits
        let icons    = vm.portalIcons
        VStack(alignment: .leading, spacing: 14) {
            Text(vm.portalTitle).font(.system(size: 16, weight: .bold)).foregroundColor(.primary)
            Text(vm.portalDesc).font(.system(size: 13)).foregroundColor(.secondary)
                .lineSpacing(4).fixedSize(horizontal: false, vertical: true)
            Divider()
            Text("KEY BENEFITS").font(.system(size: 10, weight: .bold)).foregroundColor(vm.solution.accentColor)
            VStack(alignment: .leading, spacing: 10) {
                ForEach(Array(benefits.enumerated()), id: \.offset) { index, benefit in
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: index < icons.count ? icons[index] : "checkmark.circle.fill")
                            .font(.system(size: 14)).foregroundColor(vm.solution.accentColor)
                            .frame(width: 32, height: 32).background(vm.solution.accentColor.opacity(0.1)).cornerRadius(8)
                        Text(benefit).font(.system(size: 13)).foregroundColor(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
        .padding(16)
        .background(Color(.systemBackground)).cornerRadius(14)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }

    var departmentsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(title: "Departments That Benefit",
                          subtitle: "Numerous departments within a \(vm.solution.name.lowercased()) firm stand to benefit.")
            SimpleFlowLayout(items: vm.solution.departments, accentColor: vm.solution.accentColor)
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    var relatedBlogsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(title: "Related Insights", subtitle: "")
            VStack(spacing: 10) {
                ForEach(vm.solution.relatedBlogs, id: \.title) { blog in
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "doc.richtext.fill")
                            .font(.system(size: 14)).foregroundColor(vm.solution.accentColor)
                            .frame(width: 36, height: 36).background(vm.solution.accentColor.opacity(0.1)).cornerRadius(9)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(blog.title).font(.system(size: 13, weight: .semibold)).foregroundColor(.primary)
                                .lineSpacing(3).fixedSize(horizontal: false, vertical: true)
                            Text(blog.tag.uppercased())
                                .font(.system(size: 9, weight: .bold)).foregroundColor(vm.solution.accentColor)
                                .padding(.horizontal, 7).padding(.vertical, 3)
                                .background(vm.solution.accentColor.opacity(0.08)).cornerRadius(4)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").font(.system(size: 11)).foregroundColor(.secondary)
                    }
                    .padding(14)
                    .background(Color(.systemBackground)).cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.04), radius: 6, x: 0, y: 2)
                }
            }
        }
        .padding(20)
    }

    var ctaBanner: some View {
        ZStack {
            LinearGradient(colors: [vm.solution.accentColor, vm.solution.accentColor.opacity(0.8)],
                           startPoint: .leading, endPoint: .trailing)
            VStack(spacing: 14) {
                Text("Ready to Transform Your\n\(vm.solution.name) Operations?")
                    .font(.system(size: 20, weight: .black)).foregroundColor(.white)
                    .multilineTextAlignment(.center).lineSpacing(4)
                NavigationLink(value: AppDestination.bookDemo) {
                    Text("Book A Demo")
                        .font(.system(size: 13, weight: .bold)).foregroundColor(vm.solution.accentColor)
                        .padding(.horizontal, 28).padding(.vertical, 12)
                        .background(Color.white).cornerRadius(6)
                }
            }
            .padding(28)
        }
    }
}

// MARK: - Flow Layout

struct SimpleFlowLayout: View {
    let items: [String]
    let accentColor: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(makeRows().indices, id: \.self) { rowIndex in
                HStack(spacing: 8) {
                    ForEach(makeRows()[rowIndex], id: \.self) { item in
                        Text(item)
                            .font(.system(size: 12, weight: .semibold)).foregroundColor(accentColor)
                            .padding(.horizontal, 14).padding(.vertical, 8)
                            .background(accentColor.opacity(0.08)).cornerRadius(20)
                    }
                }
            }
        }
    }
    private func makeRows() -> [[String]] {
        var rows: [[String]] = []
        var current: [String] = []
        for (i, item) in items.enumerated() {
            current.append(item)
            if current.count == 3 || i == items.count - 1 {
                rows.append(current); current = []
            }
        }
        return rows
    }
}

#Preview { NavigationStack { IndustrySolutionView(solution: industryIT) } }
