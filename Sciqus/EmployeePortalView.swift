//
//  EmployeePortalView.swift
//  Sciqus
//

import SwiftUI

// MARK: - Employee Portal Data

private let employeeFeatures: [Feature] = [
    Feature(icon: "person.3.fill",
            title: "Project & Team Sites",
            description: "Unlock unparalleled synergy with Project and Team Sites. Foster seamless collaboration and drive success towards common goals."),
    Feature(icon: "bubble.left.and.bubble.right.fill",
            title: "Internal Social Platform",
            description: "Organizations with strong online social networks are 7% more productive. Connect, share ideas, and grow together."),
    Feature(icon: "paintbrush.fill",
            title: "Name & Theme Your Portal",
            description: "A well-named and themed portal resonates with your company's mission, inspiring every team member towards collective success."),
    Feature(icon: "graduationcap.fill",
            title: "Training & Learning Centre",
            description: "Effortlessly build your internal training and learning center. Elevate skills, boost morale, and drive success."),
    Feature(icon: "newspaper.fill",
            title: "Company & Industry News",
            description: "72% of employees don't fully understand their company's strategy. Easy access to news, policies, and procedures changes that."),
    Feature(icon: "chart.bar.xaxis",
            title: "Dynamic Org Chart",
            description: "Showcase hierarchies, roles, and connections effortlessly. Simplify complexities and foster transparency across your organization."),
    Feature(icon: "magnifyingglass",
            title: "Central Search",
            description: "With a single keystroke, unlock a treasure trove of knowledge across the employee portal. Efficiency reigns as answers emerge swiftly.")
]

private let employeeValueProps: [Feature] = [
    Feature(icon: "lock.open.fill",
            title: "Centralized Access",
            description: "One place for all organizational information and resources."),
    Feature(icon: "bubble.left.fill",
            title: "Communication & Collaboration",
            description: "For a productive workplace with ease of dealings."),
    Feature(icon: "hand.raised.fill",
            title: "Empowerment & Engagement",
            description: "Making the workplace the best place to work.")
]

// MARK: - Employee Portal View

struct EmployeePortalView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                valuePropSection
                featuresSection
                integrationsSection
                ctaBanner
            }
        }
        .navigationTitle("Employee Portal")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Hero
    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [Color(red: 0.18, green: 0.38, blue: 0.62), Color(red: 0.29, green: 0.46, blue: 128/255)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle()
                .fill(Color.white.opacity(0.05))
                .frame(width: 200, height: 200)
                .offset(x: 140, y: -40)
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 120, height: 120)
                .offset(x: -40, y: 60)

            VStack(alignment: .leading, spacing: 14) {
                Label("EMPLOYEE PORTAL", systemImage: "person.crop.square.fill")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.white.opacity(0.7))

                Text("Empower Your Workforce with Centralized Access & Seamless Collaboration")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                    .lineSpacing(4)

                Text("Enhanced productivity through effective engagement for every employee.")
                    .font(.system(size: 13))
                    .foregroundColor(.white.opacity(0.85))
                    .lineSpacing(4)

                HStack(spacing: 12) {
                    NavigationLink(value: AppDestination.bookDemo) {
                        Text("Book A Demo")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(red: 0.18, green: 0.38, blue: 0.62))
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(Color.white)
                            .cornerRadius(6)
                    }
                    Button(action: {}) {
                        HStack(spacing: 6) {
                            Image(systemName: "play.circle.fill")
                            Text("Watch Video")
                        }
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.white)
                    }
                }
            }
            .padding(24)
            .padding(.bottom, 8)
        }
        .frame(height: 300)
    }

    // MARK: Value Props
    var valuePropSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(
                title: "Built For Your People",
                subtitle: "Give every employee the tools they need to do their best work."
            )
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(employeeValueProps) { prop in
                    ValuePropCard(feature: prop)
                }
                ValuePropCard(feature: Feature(
                    icon: "sparkles",
                    title: "Smart Integrations",
                    description: "Seamlessly connect with Gmail, Outlook, Google Calendar, and more."
                ))
                .gridCellColumns(2)
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    // MARK: Features
    var featuresSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(
                title: "Everything Your Team Needs",
                subtitle: "A complete intranet experience that keeps everyone aligned and engaged."
            )
            VStack(spacing: 12) {
                ForEach(employeeFeatures) { feature in
                    FeatureCard(feature: feature)
                }
            }
        }
        .padding(20)
    }

    // MARK: Integrations
    var integrationsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(
                title: "Seamless Integrations",
                subtitle: "Fetch and highlight your latest emails, calendar events, and more."
            )
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 16) {
                ForEach(appIntegrations, id: \.label) { item in
                    IntegrationBadge(icon: item.icon, label: item.label)
                }
            }
            .padding(.vertical, 8)
        }
        .padding(20)
        .background(Color.sciqusLight)
    }

    // MARK: CTA
    var ctaBanner: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.18, green: 0.38, blue: 0.62), Color(red: 0.18, green: 0.38, blue: 0.62).opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            )
            VStack(spacing: 14) {
                Text("Ready to Build a\nSmarter Workplace?")
                    .font(.system(size: 20, weight: .black))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                NavigationLink(value: AppDestination.bookDemo) {
                    Text("Book A Demo")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(Color(red: 0.18, green: 0.38, blue: 0.62))
                        .padding(.horizontal, 28)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .cornerRadius(6)
                }
            }
            .padding(28)
        }
    }
}

#Preview {
    NavigationStack { EmployeePortalView() }
}
