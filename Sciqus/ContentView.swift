//
//  ContentView.swift
//  Sciqus

import SwiftUI

// MARK: - Reusable UI Components

struct SciqusButton: View {
    let title: String
    let style: ButtonStyle
    let action: () -> Void

    enum ButtonStyle { case primary, outline, ghost }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(style == .primary ? .white : .sciqusPurple)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(style == .primary ? Color.sciqusPurple : Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(style == .outline ? Color.sciqusPurple : Color.clear, lineWidth: 1.5)
                )
                .cornerRadius(6)
        }
    }
}

struct SectionHeader: View {
    let title: String
    let subtitle: String
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 20, weight: .black))
                .foregroundColor(.primary)
            if !subtitle.isEmpty {
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .lineSpacing(4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct FeatureCard: View {
    let feature: Feature
    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: feature.icon)
                .font(.system(size: 18))
                .foregroundColor(.sciqusPurple)
                .frame(width: 44, height: 44)
                .background(Color.sciqusLight)
                .cornerRadius(10)
            VStack(alignment: .leading, spacing: 4) {
                Text(feature.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.primary)
                Text(feature.description)
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .top)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

struct ValuePropCard: View {
    let feature: Feature
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: feature.icon)
                .font(.system(size: 22))
                .foregroundColor(.sciqusRed)
                .frame(width: 48, height: 48)
                .background(Color.sciqusRed.opacity(0.08))
                .cornerRadius(12)
            Text(feature.title)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
            Text(feature.description)
                .font(.system(size: 11))
                .foregroundColor(.secondary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .padding(14)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.04), radius: 6, x: 0, y: 2)
    }
}

struct IntegrationBadge: View {
    let icon: String
    let label: String
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.sciqusPurple)
                .frame(width: 48, height: 48)
                .background(Color.sciqusLight)
                .cornerRadius(12)
            Text(label)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(.secondary)
        }
    }
}

struct BlogCard: View {
    let post: BlogPost
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(post.tag.uppercased())
                .font(.system(size: 9, weight: .bold))
                .foregroundColor(.sciqusRed)
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(Color.sciqusRed.opacity(0.08))
                .cornerRadius(4)
            Text(post.title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.primary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
            Text("Read More →")
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(.sciqusPurple)
        }
        .padding(14)
        .frame(width: 220, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 2)
    }
}

struct FooterColumn: View {
    let title: String
    let links: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.secondary)
            ForEach(links, id: \.self) { link in
                Text(link)
                    .font(.system(size: 13))
                    .foregroundColor(.primary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - Sidebar

struct SidebarMenu: View {
    var vm: HomeViewModel

    var body: some View {
        ZStack(alignment: .leading) {
            if vm.isMenuOpen {
                Color.black.opacity(0.35)
                    .ignoresSafeArea()
                    .onTapGesture { vm.closeMenu() }

                VStack(alignment: .leading, spacing: 0) {
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            HStack(spacing: 4) {
                                Text("Sciqus")
                                    .font(.system(size: 22, weight: .black))
                                    .foregroundColor(.sciqusPurple)
                                Circle()
                                    .fill(Color.sciqusRed)
                                    .frame(width: 6, height: 6)
                                    .offset(y: -6)
                            }
                            Text("Infotech")
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Button(action: { vm.closeMenu() }) {
                            Image(systemName: "xmark")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.secondary)
                                .padding(8)
                                .background(Color(.systemGray6))
                                .clipShape(Circle())
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 60)
                    .padding(.bottom, 24)

                    Divider()

                    ScrollView {
                        VStack(alignment: .leading, spacing: 4) {
                            MenuSection(title: "PRODUCTS") {
                                SidebarRow(icon: "cpu.fill",              label: "AMS",             destination: .ams,                  vm: vm)
                                SidebarRow(icon: "person.crop.square.fill", label: "Employee Portal", destination: .employeePortal,       vm: vm)
                                SidebarRow(icon: "shippingbox.fill",      label: "Vendor Portal",   destination: .vendorPortal,          vm: vm)
                            }
                            MenuSection(title: "SOLUTIONS") {
                                SidebarRow(icon: "desktopcomputer",  label: "IT / ITES",       destination: .industryIT,             vm: vm)
                                SidebarRow(icon: "gearshape.2.fill", label: "Manufacturing",   destination: .industryManufacturing,  vm: vm)
                                SidebarRow(icon: "bag.fill",         label: "Retail",          destination: .industryRetail,         vm: vm)
                                SidebarRow(icon: "tag.fill",         label: "Fashion",         destination: .industryFashion,        vm: vm)
                                SidebarRow(icon: "fork.knife",       label: "Food & Beverages",destination: .industryFoodBeverages,  vm: vm)
                            }
                            MenuSection(title: "RESOURCES") {
                                SidebarRow(icon: "doc.richtext.fill", label: "Blogs",      destination: .blogs,    vm: vm)
                                SidebarRow(icon: "tag.fill",          label: "Pricing",    destination: .pricing,  vm: vm)
                                SidebarRow(icon: "phone.fill",        label: "Contact Us", destination: .contact,  vm: vm)
                            }
                            MenuSection(title: "COMPANY") {
                                SidebarRow(icon: "info.circle.fill", label: "About Us", destination: .about,  vm: vm)
                                SidebarRow(icon: "briefcase.fill",   label: "Join Us",  destination: .joinUs, vm: vm)
                            }
                        }
                        .padding(.top, 8)
                    }

                    Divider()

                    SciqusButton(title: "Book A Demo", style: .primary) {
                        vm.navigateFromMenu(to: .bookDemo)
                    }
                    .padding(20)
                }
                .frame(width: 280)
                .background(Color(.systemBackground))
                .transition(.move(edge: .leading))
            }
        }
    }
}

struct SidebarRow: View {
    let icon: String
    let label: String
    let destination: AppDestination
    var vm: HomeViewModel

    var body: some View {
        Button(action: { vm.navigateFromMenu(to: destination) }) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundColor(.sciqusPurple)
                    .frame(width: 28)
                Text(label)
                    .font(.system(size: 15))
                    .foregroundColor(.primary)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .contentShape(Rectangle())
        }
    }
}

struct MenuSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.secondary)
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 4)
            content
        }
    }
}

// MARK: - Home View

struct ContentView: View {
    @State private var vm = HomeViewModel()

    var body: some View {
        @Bindable var vm = vm
        ZStack(alignment: .leading) {
            NavigationStack(path: $vm.navPath) {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        heroSection
                        valuePropSection
                        featuresSection
                        integrationsSection
                        industriesSection
                        blogSection
                        footerSection
                    }
                }
                .ignoresSafeArea(edges: .top)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: { vm.openMenu() }) {
                            Image(systemName: "line.3.horizontal")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.white)
                        }
                    }
                    ToolbarItem(placement: .principal) {
                        HStack(spacing: 3) {
                            Text("Sciqus")
                                .font(.system(size: 17, weight: .black))
                                .foregroundColor(.white)
                            Circle()
                                .fill(Color.white)
                                .frame(width: 5, height: 5)
                                .offset(y: -5)
                        }
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        SciqusButton(title: "Book Demo", style: .primary) {
                            vm.navigate(to: .bookDemo)
                        }
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(.hidden, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .navigationDestination(for: AppDestination.self) { destination in
                    switch destination {
                    case .ams:                   AMSView()
                    case .employeePortal:        EmployeePortalView()
                    case .vendorPortal:          VendorPortalView()
                    case .pricing:               PricingView()
                    case .about:                 AboutView()
                    case .joinUs:                JoinUsView()
                    case .contact:               ContactView()
                    case .blogs:                 BlogsView()
                    case .bookDemo:              BookDemoView()
                    case .industryIT:            IndustrySolutionView(solution: industryIT)
                    case .industryManufacturing: IndustrySolutionView(solution: industryManufacturing)
                    case .industryRetail:        IndustrySolutionView(solution: industryRetail)
                    case .industryFashion:       IndustrySolutionView(solution: industryFashion)
                    case .industryFoodBeverages: IndustrySolutionView(solution: industryFoodBeverages)
                    case .blogDetail(let post):  BlogDetailView(post: post)
                    }
                }
            }
            SidebarMenu(vm: vm)
        }
    }

    // MARK: - Hero
    var heroSection: some View {
        TabView(selection: $vm.heroPage) {
            ForEach(vm.slides.indices, id: \.self) { i in
                ZStack {
                    LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.75)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                    Circle().fill(Color.white.opacity(0.05)).frame(width: 220, height: 220).offset(x: 100, y: -60)
                    Circle().fill(Color.sciqusRed.opacity(0.15)).frame(width: 140, height: 140).offset(x: -80, y: 80)
                    VStack(alignment: .leading, spacing: 16) {
                        Spacer()
                        Text(vm.slides[i].headline)
                            .font(.system(size: 24, weight: .black)).foregroundColor(.white).lineSpacing(4)
                        Text(vm.slides[i].subtitle)
                            .font(.system(size: 13)).foregroundColor(.white.opacity(0.85)).lineSpacing(4)
                        HStack(spacing: 12) {
                            Button(action: { vm.navigate(to: .bookDemo) }) {
                                Text(vm.slides[i].cta)
                                    .font(.system(size: 13, weight: .bold)).foregroundColor(.sciqusPurple)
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
                        Spacer().frame(height: 40)
                    }
                    .padding(.horizontal, 24).frame(maxWidth: .infinity, alignment: .leading)
                }
                .tag(i)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .frame(height: 320)
    }

    // MARK: - Value Props
    var valuePropSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Why Sciqus?",
                          subtitle: "Everything you need to manage, retain, and grow your customer base.")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], alignment: .leading, spacing: 12) {
                ForEach(vm.valueProps) { prop in ValuePropCard(feature: prop) }
            }
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Features
    var featuresSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Everything In One Portal",
                          subtitle: "A unified self-service experience that delights customers and drives loyalty.")
            VStack(spacing: 12) {
                ForEach(vm.features) { feature in FeatureCard(feature: feature) }
            }
        }
        .padding(20)
    }

    // MARK: - Integrations
    var integrationsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Seamless Integrations",
                          subtitle: "Connect with the tools your team already uses for enhanced efficiency.")
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 16) {
                ForEach(vm.integrations, id: \.label) { item in
                    IntegrationBadge(icon: item.icon, label: item.label)
                }
            }
            .padding(.vertical, 8)
        }
        .padding(20)
        .background(Color.sciqusLight)
    }

    // MARK: - Industries
    var industriesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: "Built For Your Industry",
                          subtitle: "Tailored solutions across verticals to match your unique business needs.")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(vm.industries.indices, id: \.self) { i in
                        Button(action: { vm.selectIndustry(i) }) {
                            Text(vm.industries[i].name)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(vm.selectedIndustryIndex == i ? .white : .sciqusPurple)
                                .padding(.horizontal, 14).padding(.vertical, 8)
                                .background(vm.selectedIndustryIndex == i ? Color.sciqusPurple : Color.sciqusLight)
                                .cornerRadius(20)
                        }
                    }
                }
                .padding(.horizontal, 1)
            }
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    Image(systemName: vm.selectedIndustry.icon)
                        .font(.system(size: 22)).foregroundColor(.sciqusPurple)
                        .frame(width: 50, height: 50).background(Color.sciqusLight).cornerRadius(12)
                    Text(vm.selectedIndustry.name)
                        .font(.system(size: 17, weight: .bold)).foregroundColor(.primary)
                }
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(vm.selectedIndustry.bullets, id: \.self) { bullet in
                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 14)).foregroundColor(.sciqusRed)
                            Text(bullet).font(.system(size: 13)).foregroundColor(.primary)
                        }
                    }
                }
                SciqusButton(title: "See \(vm.selectedIndustry.name) Solution", style: .outline) {
                    vm.navigate(to: vm.selectedIndustryDestination)
                }
                .padding(.top, 4)
            }
            .padding(16)
            .background(Color(.systemBackground))
            .cornerRadius(14)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
        .padding(20)
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Blog
    var blogSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                SectionHeader(title: "Latest Insights", subtitle: "")
                Spacer()
                Button(action: { vm.navigate(to: .blogs) }) {
                    Text("View All").font(.system(size: 12, weight: .semibold)).foregroundColor(.sciqusPurple)
                }
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(vm.blogPosts) { post in BlogCard(post: post) }
                }
                .padding(.horizontal, 1)
            }
        }
        .padding(20)
    }

    // MARK: - Footer
    var footerSection: some View {
        VStack(spacing: 0) {
            ZStack {
                LinearGradient(colors: [Color.sciqusPurple, Color.sciqusPurple.opacity(0.8)],
                               startPoint: .leading, endPoint: .trailing)
                VStack(spacing: 14) {
                    Text("Ready to Transform\nYour Customer Experience?")
                        .font(.system(size: 20, weight: .black)).foregroundColor(.white)
                        .multilineTextAlignment(.center).lineSpacing(4)
                    Text("Join hundreds of businesses using Sciqus to retain and grow their customer base.")
                        .font(.system(size: 12)).foregroundColor(.white.opacity(0.85))
                        .multilineTextAlignment(.center).lineSpacing(3)
                    HStack(spacing: 12) {
                        Button(action: { vm.navigate(to: .bookDemo) }) {
                            Text("Book A Demo")
                                .font(.system(size: 13, weight: .bold)).foregroundColor(.sciqusPurple)
                                .padding(.horizontal, 22).padding(.vertical, 11)
                                .background(Color.white).cornerRadius(6)
                        }
                        Button(action: { vm.navigate(to: .pricing) }) {
                            Text("View Pricing")
                                .font(.system(size: 13, weight: .semibold)).foregroundColor(.white)
                                .padding(.horizontal, 22).padding(.vertical, 11)
                                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.white.opacity(0.6), lineWidth: 1.5))
                        }
                    }
                }
                .padding(28)
            }
            VStack(alignment: .leading, spacing: 20) {
                HStack(alignment: .top, spacing: 0) {
                    FooterColumn(title: "PRODUCTS",  links: ["AMS", "Employee Portal", "Vendor Portal"])
                    FooterColumn(title: "SOLUTIONS", links: ["IT/ITES", "Manufacturing", "Retail", "Fashion", "Food & Beverages"])
                }
                HStack(alignment: .top, spacing: 0) {
                    FooterColumn(title: "RESOURCES", links: ["Blogs", "Book A Demo", "Pricing"])
                    FooterColumn(title: "COMPANY",   links: ["About Us", "Join Us", "Contact Us"])
                }
                Divider()
                HStack {
                    Text("© 2025 Sciqus Infotech Pvt. Ltd.")
                        .font(.system(size: 11)).foregroundColor(.secondary)
                    Spacer()
                    HStack(spacing: 16) {
                        Image(systemName: "f.square.fill")
                        Image(systemName: "camera.fill")
                        Image(systemName: "link")
                    }
                    .font(.system(size: 16)).foregroundColor(.sciqusPurple)
                }
            }
            .padding(20)
            .background(Color(.systemGroupedBackground))
        }
    }
}

#Preview { ContentView() }
