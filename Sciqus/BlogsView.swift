//
//  BlogsView.swift
//  Sciqus

import SwiftUI

struct BlogsView: View {
    @State private var vm = BlogsViewModel()

    var body: some View {
        VStack(spacing: 0) {
            // Search bar
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass").foregroundColor(.secondary)
                TextField("Search blogs...", text: $vm.searchText)
                    .font(.system(size: 14))
                if !vm.searchText.isEmpty {
                    Button(action: { vm.clearSearch() }) {
                        Image(systemName: "xmark.circle.fill").foregroundColor(.secondary)
                    }
                }
            }
            .padding(.horizontal, 14).padding(.vertical, 10)
            .background(Color(.systemGray6)).cornerRadius(10)
            .padding(.horizontal, 16).padding(.vertical, 12)

            // Filter tabs
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(vm.filterTabs, id: \.self) { tab in
                        Button(action: { vm.selectFilter(tab) }) {
                            Text(tab)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(vm.selectedFilter == tab ? .white : .sciqusPurple)
                                .padding(.horizontal, 14).padding(.vertical, 8)
                                .background(vm.selectedFilter == tab ? Color.sciqusPurple : Color.sciqusLight)
                                .cornerRadius(20)
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
            .padding(.bottom, 12)

            Divider()

            ScrollView(showsIndicators: false) {
                if vm.filteredPosts.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "doc.fill")
                            .font(.system(size: 40)).foregroundColor(.secondary)
                        Text("No posts found")
                            .font(.system(size: 16, weight: .semibold)).foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity).padding(.top, 60)
                } else {
                    LazyVStack(spacing: 12) {
                        ForEach(vm.filteredPosts) { post in
                            NavigationLink(value: AppDestination.blogDetail(post)) {
                                BlogFullCard(post: post)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(16)
                }
            }
        }
        .navigationTitle("Blogs")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Blog Full Card

struct BlogFullCard: View {
    let post: BlogPostFull
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Text(post.tag.uppercased())
                    .font(.system(size: 9, weight: .bold)).foregroundColor(.sciqusRed)
                    .padding(.horizontal, 8).padding(.vertical, 3)
                    .background(Color.sciqusRed.opacity(0.08)).cornerRadius(4)
                Spacer()
                HStack(spacing: 4) {
                    Image(systemName: "clock").font(.system(size: 10))
                    Text(post.readTime + " read").font(.system(size: 10))
                }
                .foregroundColor(.secondary)
            }
            Text(post.title)
                .font(.system(size: 14, weight: .bold)).foregroundColor(.primary)
                .lineSpacing(3).fixedSize(horizontal: false, vertical: true)
            Text(post.excerpt)
                .font(.system(size: 12)).foregroundColor(.secondary)
                .lineSpacing(3).lineLimit(3).fixedSize(horizontal: false, vertical: true)
            HStack {
                Text(post.category)
                    .font(.system(size: 10, weight: .medium)).foregroundColor(.sciqusPurple)
                Spacer()
                Text("Read More →")
                    .font(.system(size: 12, weight: .bold)).foregroundColor(.sciqusPurple)
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 2)
    }
}

#Preview { NavigationStack { BlogsView() } }
