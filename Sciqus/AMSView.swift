//
//  AMSView.swift
//  Sciqus
//

import SwiftUI

// MARK: - AMS Data

private let amsFeatures: [Feature] = [
    Feature(icon: "chart.bar.doc.horizontal.fill",
            title: "Account Insights The Easiest Way",
            description: "Real-time access to account details, transaction histories, and personalized support. Empowers customers and cultivates loyalty."),
    Feature(icon: "arrow.up.right.circle.fill",
            title: "Re-Imagine The Opportunities",
            description: "Subtly boost revenue by identifying upselling and cross-selling opportunities tailored to customer preferences."),
    Feature(icon: "ticket.fill",
            title: "Ticketing Insights",
            description: "Immediate access to live chat with support agents. Resolve issues quickly and efficiently for a smooth, satisfying experience."),
    Feature(icon: "calendar.badge.plus",
            title: "Client Meetings With Assisted Bookings",
            description: "Seamless meeting scheduling via calendar integration. Empower clients to effortlessly book meeting slots."),
    Feature(icon: "doc.text.fill",
            title: "Quick View Of Invoices & Payments",
            description: "Transform payment experiences with secure payment gateways integrated within the portal for hassle-free transactions."),
    Feature(icon: "folder.fill",
            title: "Contracts & Legal Documents",
            description: "Access contracts, invoices, and legal documents effortlessly. Critical information at your customers' fingertips, anytime."),
    Feature(icon: "star.fill",
            title: "Delighted Customers = More Referrals",
            description: "Leverage satisfied customers through seamless referrals and repeat purchases. Boost revenue and strengthen brand advocacy.")
]

private let amsValueProps: [Feature] = [
    Feature(icon: "arrow.clockwise.circle.fill",
            title: "Retain & Ensure Business Continuation",
            description: "Ensure business continuity with repeat business and renewals."),
    Feature(icon: "lightbulb.fill",
            title: "Identify New Opportunities",
            description: "Upsell, cross-sell within accounts with clearly defined roles."),
    Feature(icon: "person.2.fill",
            title: "Generate Referral Business",
            description: "Targeted approach of referrals with easy team alignment.")
]

// MARK: - AMS View

struct AMSView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                amsHero
                valuePropSection
                featuresSection
                integrationsSection
                ctaBanner
            }
        }
        .navigationTitle("AMS")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Hero
    var amsHero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.75)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle()
                .fill(Color.white.opacity(0.05))
                .frame(width: 200, height: 200)
                .offset(x: 140, y: -40)
            Circle()
                .fill(Color.sciqusRed.opacity(0.15))
                .frame(width: 120, height: 120)
                .offset(x: -40, y: 60)

            VStack(alignment: .leading, spacing: 14) {
                Text("AI-POWERED ACCOUNT\nMANAGEMENT SOLUTION")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                    .lineSpacing(4)

                Text("Manage, Retain and Grow your existing customers with easy team alignment and clear vision.")
                    .font(.system(size: 13))
                    .foregroundColor(.white.opacity(0.85))
                    .lineSpacing(4)

                HStack(spacing: 12) {
                    NavigationLink(value: AppDestination.bookDemo) {
                        Text("Book A Demo")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.sciqusPurple)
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
        .frame(height: 280)
    }

    // MARK: Value Props
    var valuePropSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(
                title: "Why AMS?",
                subtitle: "Everything you need to manage, retain, and grow your customer base."
            )
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(amsValueProps) { prop in
                    ValuePropCard(feature: prop)
                }
                ValuePropCard(feature: Feature(
                    icon: "sparkles",
                    title: "AI-Powered Insights",
                    description: "Predict churn, surface opportunities, and automate follow-ups with AI."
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
                title: "Everything In One Portal",
                subtitle: "A unified self-service experience that delights customers and drives loyalty."
            )
            VStack(spacing: 12) {
                ForEach(amsFeatures) { feature in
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
                subtitle: "Connect with the tools your team already uses."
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
                colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            )
            VStack(spacing: 14) {
                Text("Ready to Transform\nYour Account Management?")
                    .font(.system(size: 20, weight: .black))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                NavigationLink(value: AppDestination.bookDemo) {
                    Text("Book A Demo")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.sciqusPurple)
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
    NavigationStack { AMSView() }
}
