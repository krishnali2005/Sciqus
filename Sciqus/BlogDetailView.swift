//
//  BlogDetailView.swift
//  Sciqus
//

import SwiftUI

struct BlogDetailView: View {
    let post: BlogPostFull

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                hero
                contentSection
                relatedSection
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Hero
    var hero: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.72)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle()
                .fill(Color.white.opacity(0.05))
                .frame(width: 180, height: 180)
                .offset(x: 140, y: -30)

            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    Text(post.tag.uppercased())
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.sciqusRed)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(5)

                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .font(.system(size: 10))
                        Text(post.readTime + " read")
                            .font(.system(size: 10))
                    }
                    .foregroundColor(.white.opacity(0.7))
                }

                Text(post.title)
                    .font(.system(size: 20, weight: .black))
                    .foregroundColor(.white)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                Text(post.category)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
            }
            .padding(24)
            .padding(.bottom, 8)
        }
        .frame(minHeight: 240)
    }

    // MARK: Content
    var contentSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Excerpt / intro
            Text(post.excerpt)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.primary)
                .lineSpacing(5)
                .fixedSize(horizontal: false, vertical: true)

            Divider()

            // Simulated article body paragraphs
            VStack(alignment: .leading, spacing: 16) {
                ForEach(generateParagraphs(for: post), id: \.self) { paragraph in
                    Text(paragraph)
                        .font(.system(size: 14))
                        .foregroundColor(.primary.opacity(0.85))
                        .lineSpacing(5)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            Divider()

            // Share / CTA
            VStack(spacing: 12) {
                Text("Found this useful?")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.primary)

                NavigationLink(value: AppDestination.bookDemo) {
                    HStack(spacing: 8) {
                        Image(systemName: "calendar.badge.plus")
                        Text("Book A Demo")
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(Color.sciqusPurple)
                    .cornerRadius(10)
                }
            }
            .padding(16)
            .background(Color.sciqusLight)
            .cornerRadius(12)
        }
        .padding(20)
    }

    // MARK: Related Posts
    var relatedSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(title: "More Insights", subtitle: "")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(allBlogPosts.filter { $0.id != post.id }.prefix(4)) { related in
                        NavigationLink(value: AppDestination.blogDetail(related)) {
                            BlogCard(post: BlogPost(title: related.title, tag: related.tag))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 1)
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    // MARK: Paragraph generator
    private func generateParagraphs(for post: BlogPostFull) -> [String] {
        // Returns contextual body copy based on the post category
        switch post.category {
        case "Customer Portal":
            return [
                "In today's competitive landscape, retaining existing customers is far more cost-effective than acquiring new ones. Studies consistently show that increasing customer retention by just 5% can boost profits by 25–95%. Self-service portals are one of the most powerful tools available to achieve this.",
                "By giving customers 24/7 access to their account information, order history, support tickets, and personalized recommendations, organizations create a frictionless experience that builds trust and loyalty over time.",
                "AI-powered features take this further — predicting churn before it happens, surfacing upsell opportunities at the right moment, and automating follow-up communications so your team can focus on high-value interactions.",
                "The result is a virtuous cycle: happier customers generate more referrals, which reduces acquisition costs, which frees up budget to invest further in the customer experience."
            ]
        case "Employee Portal":
            return [
                "The modern workplace demands more than just a shared drive and an email chain. Employees expect the same seamless digital experiences at work that they enjoy as consumers — and organizations that deliver this see measurable gains in productivity, engagement, and retention.",
                "Employee intranet portals serve as the central nervous system of an organization. From onboarding new hires to distributing policy updates, from recognizing achievements to enabling remote collaboration, a well-designed portal touches every aspect of the employee lifecycle.",
                "Research from Deloitte shows that organizations with strong digital workplace tools are 7% more productive than those without. The ROI compounds over time as institutional knowledge is captured, searchable, and accessible to everyone.",
                "The key is not just deploying a portal, but designing one that employees actually want to use — with intuitive navigation, relevant content, and integrations with the tools they already rely on."
            ]
        case "Vendor Portal":
            return [
                "Supply chain disruptions have made one thing clear: the strength of your vendor relationships directly impacts your ability to serve customers. Organizations that invest in transparent, collaborative vendor portals are better positioned to weather uncertainty and capitalize on opportunities.",
                "A modern vendor portal goes far beyond invoice submission. It enables real-time visibility into order status, capacity planning, compliance tracking, and performance analytics — giving both parties the information they need to make better decisions faster.",
                "ERP and SAP integrations eliminate the manual data entry that plagues procurement teams, reducing errors and freeing up time for strategic work. When your systems talk to each other, your people can focus on building relationships rather than chasing paperwork.",
                "The organizations seeing the greatest results are those that treat their vendor portal as a partnership platform — not just a transaction system."
            ]
        default:
            return [
                "Digital transformation is no longer optional for businesses that want to remain competitive. Self-service portals represent one of the highest-ROI investments an organization can make — reducing operational costs while simultaneously improving the experience for customers, employees, and vendors.",
                "The key to success lies in choosing a platform that is flexible enough to adapt to your specific industry requirements, while being robust enough to scale as your business grows.",
                "Sciqus has spent years refining its approach to self-service portal development, working with organizations across IT, manufacturing, retail, fashion, and food & beverages to deliver solutions that drive measurable business outcomes.",
                "Whether you're looking to reduce support ticket volume, accelerate procurement cycles, or improve employee engagement, the right portal can be a transformative force for your organization."
            ]
        }
    }
}


#Preview {
    NavigationStack {
        BlogDetailView(post: allBlogPosts[0])
    }
}
