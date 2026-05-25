# Sciqus iOS App

Mobile UI for [Sciqus Infotech](https://sciqus.com) — an AI-powered self-service portal platform for managing customers, employees, and vendors.

---

## Architecture

The app follows **MVVM** using Swift's native `@Observable` macro (iOS 17+).

- **Models** — pure data structs, no logic
- **ViewModels** — own all state and business logic, marked `@Observable`
- **Views** — observe their ViewModel via `@State`, contain zero logic

Navigation is managed centrally in `HomeViewModel` via a `NavigationPath`, with `NavigationLink(value:)` used throughout for type-safe routing.

---

## Project Structure

```
Sciqus/
├── SciqusApp.swift              # App entry point
├── Models.swift                 # All shared data models + AppDestination enum
├── AppData.swift                # All static content (features, industries, blogs, etc.)
│
├── ContentView.swift            # Home screen + NavigationStack + all shared UI components
│                                # (SciqusButton, FeatureCard, ValuePropCard, SectionHeader, etc.)
│
├── ViewModels/
│   ├── HomeViewModel.swift      # Navigation path, menu state, hero/industry selection
│   ├── BlogsViewModel.swift     # Filter + search state
│   ├── ContactViewModel.swift   # Form fields + validation
│   ├── BookDemoViewModel.swift  # Demo form fields + validation
│   ├── JoinUsViewModel.swift    # Accordion role expansion
│   ├── PricingViewModel.swift   # Portal tab selection
│   ├── AboutViewModel.swift     # Impact tab selection
│   └── IndustrySolutionViewModel.swift  # Portal tab selection per industry
│
├── AMSView.swift                # AMS product page
├── EmployeePortalView.swift     # Employee Portal product page
├── VendorPortalView.swift       # Vendor Portal product page
├── IndustrySolutionView.swift   # Reusable industry page (IT, Manufacturing, Retail, Fashion, F&B)
├── PricingView.swift            # Pricing + feature comparison
├── AboutView.swift              # About Us + company values + impact
├── JoinUsView.swift             # Careers + open roles accordion
├── ContactView.swift            # Contact form
├── BookDemoView.swift           # Book A Demo form
├── BlogsView.swift              # Blog listing with search + filter
└── BlogDetailView.swift         # Individual blog post
```

---

## Screens

| Screen | File | Notes |
|---|---|---|
| Home | `ContentView.swift` | Hero carousel, features, industries, blog preview, footer |
| AMS | `AMSView.swift` | Account Management Solution product page |
| Employee Portal | `EmployeePortalView.swift` | Employee intranet product page |
| Vendor Portal | `VendorPortalView.swift` | Vendor management product page |
| IT / ITES | `IndustrySolutionView.swift` | Shared view, driven by `industryIT` data |
| Manufacturing | `IndustrySolutionView.swift` | Driven by `industryManufacturing` data |
| Retail | `IndustrySolutionView.swift` | Driven by `industryRetail` data |
| Fashion | `IndustrySolutionView.swift` | Driven by `industryFashion` data |
| Food & Beverages | `IndustrySolutionView.swift` | Driven by `industryFoodBeverages` data |
| Pricing | `PricingView.swift` | Tier cards + segmented feature comparison |
| About Us | `AboutView.swift` | Mission, impact tabs, company values |
| Join Us | `JoinUsView.swift` | Culture values + expandable job listings |
| Contact Us | `ContactView.swift` | Form with validation + office details |
| Book A Demo | `BookDemoView.swift` | Demo request form with validation |
| Blogs | `BlogsView.swift` | Searchable + filterable blog list |
| Blog Detail | `BlogDetailView.swift` | Full post view + related posts |

---

## Navigation

All navigation flows through a single `NavigationPath` in `HomeViewModel`. Every screen is reachable via the `AppDestination` enum defined in `Models.swift`.

```swift
enum AppDestination: Hashable {
    case ams
    case employeePortal
    case vendorPortal
    case pricing
    case about
    case joinUs
    case contact
    case blogs
    case bookDemo
    case industryIT
    case industryManufacturing
    case industryRetail
    case industryFashion
    case industryFoodBeverages
    case blogDetail(BlogPostFull)
}
```

The sidebar menu and all "Book A Demo" / "See Solution" buttons use either `vm.navigate(to:)` or `NavigationLink(value:)` to push destinations onto the stack.

---

## Brand Colors

Defined as `Color` extensions in `Models.swift`:

| Name | Usage |
|---|---|
| `Color.sciqusPurple` | Primary brand color — buttons, icons, headings |
| `Color.sciqusRed` | Accent — value prop icons, tags, checkmarks |
| `Color.sciqusLight` | Light purple tint — card backgrounds, badges |

---

## Adding New Content

**To add a new blog post** — add a `BlogPostFull` entry to `allBlogPosts` in `AppData.swift`.

**To add a new industry** — create an `IndustrySolution` constant in `AppData.swift`, add a case to `AppDestination`, add a `SidebarRow` in `ContentView.swift`, and add the `navigationDestination` case.

**To update feature cards** — edit `homeFeatures`, `amsFeatures`, `employeeFeatures`, or `vendorFeatures` in `AppData.swift` / the respective view files.

---

## Known Limitations

- **Watch Video** buttons are UI-only — no video playback implemented
- **Apply Now** on job listings has no backend integration
- **Contact / Book Demo forms** submit locally (state only) — no API call
- **Blog content** is static placeholder text — not fetched from a CMS
- All SF Symbols used are iOS 14+ safe (iOS 16+ symbols were audited and replaced)

---

## Source

Website content sourced from [sciqus.com](https://sciqus.com).
