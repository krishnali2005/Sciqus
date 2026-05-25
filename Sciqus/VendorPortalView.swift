//
//  VendorPortalView.swift
//  Sciqus
//

import SwiftUI

// MARK: - Vendor Portal Data

private let vendorFeatures: [Feature] = [
    Feature(icon: "person.crop.circle.badge.plus",
            title: "Vendor Onboarding",
            description: "Simplify the process with streamlined documentation, real-time collaboration, and seamless integration. Ensure faster, more efficient partnerships."),
    Feature(icon: "doc.plaintext.fill",
            title: "Hassle-Free RFPs / RFQs",
            description: "Quickly generate detailed requests for quotes and connect seamlessly with top suppliers. Ensure competitive pricing and streamline vendor interactions."),
    Feature(icon: "doc.text.fill",
            title: "Contracts & ERP Integration",
            description: "Generate seamless contracts and effortlessly integrate with your ERP. Streamline procurement, enhance supply chain visibility, and ensure compliance."),
    Feature(icon: "arrow.left.arrow.right.circle.fill",
            title: "Compare Vendors & Generate POs",
            description: "Effortlessly evaluate vendor performance, pricing, and quality. Streamlined process enhances efficiency, reduces costs, and accelerates time-to-market."),
    Feature(icon: "creditcard.fill",
            title: "Invoice & Payment Transparency",
            description: "Seamlessly share invoices and payment status, ensuring clarity and trust. Streamline operations and foster collaboration with real-time updates."),
    Feature(icon: "chart.pie.fill",
            title: "Analytics & Dashboard",
            description: "Gain real-time visibility into supply chain dynamics, supplier performance, and market trends. Empower precise decision-making."),
    Feature(icon: "checkmark.seal.fill",
            title: "Vendor Capability Reports",
            description: "Access real-time insights into supplier capabilities to ensure accurate order fulfillment, timely delivery, and consistent quality.")
]

private let vendorValueProps: [Feature] = [
    Feature(icon: "cart.fill",
            title: "Streamlined Procurement",
            description: "Efficient procurement, cost-effective operations."),
    Feature(icon: "chart.bar.fill",
            title: "Data-Driven Decisions",
            description: "Optimize procurement with actionable analytics."),
    Feature(icon: "link.circle.fill",
            title: "Enhanced Vendor Relationships",
            description: "Stronger partnerships through seamless communication.")
]

// MARK: - Vendor Portal View

struct VendorPortalView: View {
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
        .navigationTitle("Vendor Portal")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Hero
    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [Color(red: 0.12, green: 0.52, blue: 0.44), Color(red: 0.12, green: 0.52, blue: 0.44).opacity(0.75)],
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
                Label("VENDOR PORTAL", systemImage: "shippingbox.fill")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.white.opacity(0.7))

                Text("Efficient Collaboration, Streamlined Processes, Stronger Vendor Relationships")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                    .lineSpacing(4)

                Text("Maximize business potential with a portal built for your supply chain.")
                    .font(.system(size: 13))
                    .foregroundColor(.white.opacity(0.85))
                    .lineSpacing(4)

                HStack(spacing: 12) {
                    NavigationLink(value: AppDestination.bookDemo) {
                        Text("Book A Demo")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(red: 0.12, green: 0.52, blue: 0.44))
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
                title: "Built For Your Supply Chain",
                subtitle: "Everything you need to manage vendors, procurement, and partnerships."
            )
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(vendorValueProps) { prop in
                    ValuePropCard(feature: prop)
                }
                ValuePropCard(feature: Feature(
                    icon: "link.circle.fill",
                    title: "ERP & SAP Integration",
                    description: "On-demand integration with legacy systems, ERPs, and SAP for unified operations."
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
                title: "Complete Vendor Management",
                subtitle: "From onboarding to payments — everything in one place."
            )
            VStack(spacing: 12) {
                ForEach(vendorFeatures) { feature in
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
                subtitle: "Connect with ERP, finance systems, and communication tools."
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
                colors: [Color(red: 0.12, green: 0.52, blue: 0.44), Color(red: 0.12, green: 0.52, blue: 0.44).opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            )
            VStack(spacing: 14) {
                Text("Ready to Strengthen\nYour Vendor Relationships?")
                    .font(.system(size: 20, weight: .black))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                NavigationLink(value: AppDestination.bookDemo) {
                    Text("Book A Demo")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(Color(red: 0.12, green: 0.52, blue: 0.44))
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
    NavigationStack { VendorPortalView() }
}
