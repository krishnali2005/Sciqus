//
//  AppData.swift
//  Sciqus
//
//  All static app-wide data in one place.

import SwiftUI

// MARK: - Home Screen Data

let heroSlides: [(headline: String, subtitle: String, cta: String)] = [
    ("AI-POWERED ACCOUNT\nMANAGEMENT SOLUTION",
     "Manage, Retain and Grow your existing customers with easy team alignment.",
     "Book A Demo"),
    ("STRENGTHEN YOUR\nACCOUNT MANAGEMENT",
     "Clear vision and direction of each action to be taken towards customer growth.",
     "Watch Video"),
    ("SELF-SERVICE PORTALS\nFOR SMART WORKPLACES",
     "Elevate customer service standards with our integrated customer portal.",
     "Know More")
]

let homeValueProps: [Feature] = [
    Feature(icon: "arrow.clockwise.circle.fill",
            title: "Retain & Ensure Business Continuation",
            description: "Ensure business continuity with repeat business and renewals."),
    Feature(icon: "lightbulb.fill",
            title: "Identify New Opportunities",
            description: "Upsell, cross-sell within accounts with clearly defined roles."),
    Feature(icon: "person.2.fill",
            title: "Generate Referral Business",
            description: "Targeted approach of referrals with easy team alignment."),
    Feature(icon: "sparkles",
            title: "AI-Powered Insights",
            description: "Leverage AI to predict churn, surface opportunities, and automate follow-ups.")
]

let homeFeatures: [Feature] = [
    Feature(icon: "chart.bar.doc.horizontal.fill",
            title: "Account Insights",
            description: "Real-time access to account details, transaction histories, and personalized support."),
    Feature(icon: "arrow.up.right.circle.fill",
            title: "Re-Imagine Opportunities",
            description: "Subtly boost revenue by identifying upselling and cross-selling opportunities."),
    Feature(icon: "ticket.fill",
            title: "Ticketing Insights",
            description: "Immediate access to live chat with support agents for quick, efficient resolutions."),
    Feature(icon: "calendar.badge.plus",
            title: "Client Meeting Bookings",
            description: "Seamless meeting scheduling via calendar integration. Empower clients to effortlessly book slots that sync with their calendars."),
    Feature(icon: "doc.text.fill",
            title: "Invoices & Payments",
            description: "Secure payment gateways integrated within the portal for hassle-free transactions."),
    Feature(icon: "folder.fill",
            title: "Contracts & Documents",
            description: "Access contracts, invoices, and legal documents effortlessly. Critical information at your customers' fingertips, anytime, anywhere."),
    Feature(icon: "star.fill",
            title: "Referrals & Loyalty",
            description: "Leverage satisfied customers through seamless referrals and repeat purchases.")
]

let homeIndustries: [Industry] = [
    Industry(name: "IT / ITES", icon: "desktopcomputer", bullets: [
        "Enhanced Customer Support",
        "Real-Time Access to Product Information",
        "Streamlined Account Management",
        "Facilitated Feedback & Communication",
        "Improved Customer Engagement & Retention"
    ]),
    Industry(name: "Manufacturing", icon: "gearshape.2.fill", bullets: [
        "Streamlined Supply Chain Visibility",
        "Real-Time Order Tracking",
        "Vendor & Partner Collaboration",
        "Quality Assurance Workflows",
        "Automated Renewal Management"
    ]),
    Industry(name: "Retail", icon: "bag.fill", bullets: [
        "Personalized Shopping Experiences",
        "Loyalty Program Management",
        "Omnichannel Customer Support",
        "Inventory & Order Visibility",
        "Seamless Returns & Refunds"
    ]),
    Industry(name: "Fashion", icon: "tag.fill", bullets: [
        "Trend-Driven Customer Insights",
        "Seasonal Campaign Management",
        "Influencer & Referral Tracking",
        "Style Preference Personalization",
        "Collection Launch Coordination"
    ]),
    Industry(name: "Food & Beverages", icon: "fork.knife", bullets: [
        "Order & Delivery Management",
        "Subscription & Loyalty Programs",
        "Supplier Relationship Portals",
        "Compliance & Quality Tracking",
        "Customer Feedback Loops"
    ])
]

let homeBlogPosts: [BlogPost] = [
    BlogPost(title: "8 Ways To Reduce Miscommunication While Handling Customers", tag: "Communication"),
    BlogPost(title: "Stop Customer Churn: AI-Powered Retention Strategies For Growth", tag: "Retention"),
    BlogPost(title: "Boost Sales Fast with AI-Powered Upselling & Cross-Selling!", tag: "Sales")
]

let appIntegrations: [(icon: String, label: String)] = [
    ("envelope.fill", "Email"),
    ("calendar", "Calendar"),
    ("creditcard.fill", "Payments"),
    ("doc.fill", "Documents"),
    ("bubble.left.fill", "Chat"),
    ("chart.pie.fill", "Analytics")
]

// MARK: - All Blog Posts

let allBlogPosts: [BlogPostFull] = [
    BlogPostFull(title: "Stop Customer Churn: AI-Powered Retention Strategies For Growth",
                 excerpt: "Customer churn rate is a major concern for IT companies all over the globe. The unpredictability of income losses arising from customer attrition demands proactive strategies.",
                 category: "Customer Portal", tag: "Retention", readTime: "5 min"),
    BlogPostFull(title: "8 Ways To Reduce Miscommunication While Handling Customers",
                 excerpt: "Miscommunication can cost businesses dearly. Here are eight proven strategies to ensure clarity and alignment in every customer interaction.",
                 category: "Communication", tag: "Communication", readTime: "4 min"),
    BlogPostFull(title: "Boost Sales Fast with AI-Powered Upselling & Cross-Selling!",
                 excerpt: "Every account manager faces the problem of upselling and cross-selling strategies, which leads to leaky revenue streams. AI changes that.",
                 category: "Customer Portal", tag: "Sales", readTime: "6 min"),
    BlogPostFull(title: "How to Improve Teamwork in Organizations",
                 excerpt: "Teamwork is defined as individuals coming together to mix their strengths and knowledge for a standard goal. Here's how to foster it.",
                 category: "Employee Portal", tag: "Teamwork", readTime: "4 min"),
    BlogPostFull(title: "How do Employee Portals boost software companies' performance?",
                 excerpt: "In the fast-paced realm of the software industry, achieving sustainable growth requires strategic investments in tools that optimize operations.",
                 category: "Employee Portal", tag: "Productivity", readTime: "5 min"),
    BlogPostFull(title: "What are the Features of Vendor Portal",
                 excerpt: "For anyone in the procurement business, manually managing a supplier database is often a time-consuming process. Vendor portals solve this.",
                 category: "Vendor Portal", tag: "Procurement", readTime: "4 min"),
    BlogPostFull(title: "Why Should Food and Beverage Companies Prioritize Employee Portals?",
                 excerpt: "In today's competitive landscape, the food and beverages industry faces numerous challenges. Employee portals offer a strategic advantage.",
                 category: "Employee Portal", tag: "F&B", readTime: "5 min"),
    BlogPostFull(title: "Optimizing Retail Expansion: The Strategic Advantage of Vendor Portals",
                 excerpt: "In the dynamic world of retail, achieving sustainable growth requires strategic innovation and efficient supply chain management.",
                 category: "Vendor Portal", tag: "Retail", readTime: "5 min"),
    BlogPostFull(title: "Maximizing Manufacturing Growth: Integrating Vendor Portals with ERP/SAP",
                 excerpt: "In the competitive landscape of manufacturing, efficiency and collaboration are essential for driving growth and staying ahead.",
                 category: "Vendor Portal", tag: "Manufacturing", readTime: "6 min"),
    BlogPostFull(title: "Why You Should Turn Your Website into App",
                 excerpt: "Most people now prefer mobile apps. In terms of accessing online content and performing daily tasks, apps offer unmatched convenience.",
                 category: "App Studio", tag: "Mobile", readTime: "3 min"),
    BlogPostFull(title: "What is Custom Application Development & Its Benefits",
                 excerpt: "Used for everything from accounting to customer relationship management, custom apps are essential in today's business landscape.",
                 category: "App Studio", tag: "Development", readTime: "4 min"),
    BlogPostFull(title: "Intranet – A Relevant Tool for Your Organization",
                 excerpt: "Internal communications are at the center of digital transformation today. As companies adopt new tools, intranets remain foundational.",
                 category: "Employee Portal", tag: "Intranet", readTime: "4 min")
]

// MARK: - Industry Solutions

let industryIT = IndustrySolution(
    name: "IT / ITES",
    tagline: "Self-service portals improve support processes, enhance the customer experience, and increase operational efficiency.",
    overview: "Customers of software companies can resolve difficulties, access resources, and manage accounts on their own through self-service portals. This reduces support ticket intake and allows support workers to focus on more complex issues.",
    accentColor: Color.sciqusPurple,
    icon: "desktopcomputer",
    vendorTitle: "Vendor Portal For IT Industry",
    vendorDesc: "The vendor portal helps software firms and their suppliers communicate, collaborate, and conduct transactions more efficiently.",
    vendorBenefits: ["Streamlined communication, collaboration, and transactions", "Improved order management, procurement, and vendor performance tracking", "Strengthens collaborations, shortens procurement cycles", "Increased operational efficiency, cost savings, and competitive advantage", "Enabling informed decision-making and accelerating business growth"],
    vendorBenefitIcons: ["person.3.fill", "cart.fill", "link.circle.fill", "chart.bar.fill", "lightbulb.fill"],
    customerTitle: "Customer Portal For IT Industry",
    customerDesc: "The Customer Portal allows for seamless interaction, assistance, and engagement with customers. It boosts customer happiness, cultivates loyalty, and encourages repeat business.",
    customerBenefits: ["Improves customer engagement, assistance, and satisfaction levels", "Quick access to product information, support resources, and troubleshooting tools", "Strengthens client relationships, increases retention rates", "Facilitating feedback collection, market insights, and product enhancements", "Helps gain competitive advantage and consolidate market leadership"],
    customerBenefitIcons: ["person.crop.circle.fill", "doc.fill", "heart.fill", "chart.bar.doc.horizontal.fill", "star.circle.fill"],
    employeeTitle: "Employee Portal For IT Industry",
    employeeDesc: "The employee intranet portal plays a critical function as a centralised hub for communication, collaboration, and knowledge sharing.",
    employeeBenefits: ["Centralised hub for communication, collaboration, and knowledge sharing", "Efficient information dissemination and better team cohesion", "Increases productivity, streamlines workflows, and supports company growth", "Improves organisational efficiency and stimulates innovation", "Offers competitive advantage, operational excellence, and strategic alignment"],
    employeeBenefitIcons: ["bubble.left.and.bubble.right.fill", "person.3.fill", "chart.bar.fill", "gearshape.fill", "star.fill"],
    departments: ["Human Resources", "Projects & Delivery", "Customer Support", "Finance", "IT Administration", "Sales", "Legal"],
    relatedBlogs: [("8 Ways To Reduce Miscommunication While Handling Customers", "Communication"), ("Stop Customer Churn: AI-Powered Retention Strategies For Growth", "Retention"), ("Boost Sales Fast with AI-Powered Upselling & Cross-Selling!", "Sales")]
)

let industryManufacturing = IndustrySolution(
    name: "Manufacturing",
    tagline: "Self-Service Portals optimizes manufacturing operations by streamlining processes, enhancing productivity, and boosting customer satisfaction.",
    overview: "Self-service portals are critical instruments in the arsenal of manufacturing companies. They enable employees to independently access important resources, reducing administrative expenses.",
    accentColor: Color(red: 0.65, green: 0.40, blue: 0.10),
    icon: "gearshape.2.fill",
    vendorTitle: "Vendor Portal For Manufacturing",
    vendorDesc: "Vendor portals streamline procurement procedures, including order management, inventory tracking, and invoice processing.",
    vendorBenefits: ["Improved procurement procedures", "Increased supply chain transparency", "Improved supplier collaboration", "Immediate access to data for educated decisions", "Improved financial and operational efficiency"],
    vendorBenefitIcons: ["cart.fill", "eye.fill", "person.3.fill", "chart.bar.doc.horizontal.fill", "banknote.fill"],
    customerTitle: "Customer Portal For Manufacturing",
    customerDesc: "Customer portals enable manufacturers to provide unrivalled service and support. Clients may track orders, get detailed product information, and raise inquiries.",
    customerBenefits: ["High levels of consumer satisfaction and loyalty", "Customised interactions and self-help features", "Increased revenue streams and market visibility", "Increased frequency of repeated transactions and recommendations", "Access detailed product information and documentation"],
    customerBenefitIcons: ["person.crop.circle.fill", "hand.raised.fill", "chart.bar.fill", "arrow.clockwise.circle.fill", "doc.text.fill"],
    employeeTitle: "Employee Portal For Manufacturing",
    employeeDesc: "Employee intranet portals serve as centralised hubs for communication, training, and cooperation in industrial organisations.",
    employeeBenefits: ["Centralised access to policy and procedure materials", "Improves team communication and collaboration", "Improves employee engagement and contentment", "Improves adherence to safety protocols and regulatory norms", "Improves productivity through faster information retrieval"],
    employeeBenefitIcons: ["doc.fill", "bubble.left.and.bubble.right.fill", "checkmark.circle.fill", "checkmark.shield.fill", "bolt.fill"],
    departments: ["Human Resources", "Production", "Customer Service", "Finance", "IT", "Supply Chain", "Quality Assurance"],
    relatedBlogs: [("Maximizing Manufacturing Growth: Integrating Vendor Portals with ERP/SAP", "Manufacturing"), ("Accelerating Manufacturing Growth: The Transformative Outcomes of Employee Portals", "Employee Portal"), ("Driving Manufacturing Growth Through Self-Service Portals", "Strategy")]
)

let industryRetail = IndustrySolution(
    name: "Retail",
    tagline: "Self-Service Portals optimise retail operations, bolstering efficiency and elevating customer satisfaction.",
    overview: "Self-Service Portals empower retail enterprises by granting customers direct access to critical services like order tracking, product details, and account management.",
    accentColor: Color(red: 0.80, green: 0.20, blue: 0.40),
    icon: "bag.fill",
    vendorTitle: "Vendor Portal For Retail",
    vendorDesc: "Vendor Portals enhance the efficiency of retail supply chains by enabling seamless communication and collaboration between retailers and suppliers.",
    vendorBenefits: ["Optimizes procurement processes, slashing lead times and expenses", "Improves real-time communication and collaboration with suppliers", "Offers transparency regarding inventory levels and order statuses", "Facilitates transparent negotiation and compliance oversight", "Cultivates robust supplier relationships and stimulates innovation"],
    vendorBenefitIcons: ["cart.fill", "bubble.left.fill", "eye.fill", "doc.text.fill", "link.circle.fill"],
    customerTitle: "Customer Portal For Retail",
    customerDesc: "Customer Portals deliver tailored shopping experiences, efficient support, and convenient access to account details.",
    customerBenefits: ["Delivers tailored shopping experiences and personalized recommendations", "Grants self-service access to order tracking and account management", "Elevates customer satisfaction and loyalty", "Enables targeted marketing initiatives and promotional campaigns", "Stimulates repeat purchases and augments lifetime customer value"],
    customerBenefitIcons: ["sparkles", "magnifyingglass", "heart.fill", "bell.fill", "arrow.clockwise.circle.fill"],
    employeeTitle: "Employee Portal For Retail",
    employeeDesc: "Employee Intranet Portals enhance retail operations by consolidating communication, training, and resource access for staff.",
    employeeBenefits: ["Centralizes employee communication, policies, and training materials", "Enhances internal collaboration and knowledge exchange", "Optimizes HR procedures like time-off requests and performance evaluations", "Elevates employee engagement and morale", "Boosts productivity and operational efficiency organization-wide"],
    employeeBenefitIcons: ["doc.fill", "person.3.fill", "calendar.badge.clock", "person.crop.circle.fill", "bolt.fill"],
    departments: ["Customer Service", "Sales", "Human Resources", "Inventory Management", "Marketing", "Finance", "IT"],
    relatedBlogs: [("Harnessing the Power of Employee Intranet Portals in Retail Industry", "Employee Portal"), ("Optimizing Retail Expansion: The Strategic Advantage of Vendor Portals", "Vendor Portal"), ("Maximizing Retail Growth with Self-Service Portals", "Strategy")]
)

let industryFashion = IndustrySolution(
    name: "Fashion",
    tagline: "Self-Service Portals optimise customer engagements, thereby elevating operational efficiency within the fashion company.",
    overview: "Self-Service Portals empower clientele to autonomously handle orders, returns, and inquiries, nurturing brand loyalty and satisfaction.",
    accentColor: Color(red: 0.55, green: 0.10, blue: 0.65),
    icon: "tag.fill",
    vendorTitle: "Vendor Portal For Fashion",
    vendorDesc: "Vendor Portals enhance communication and collaboration between fashion enterprises and suppliers, facilitating seamless inventory management.",
    vendorBenefits: ["Augmented communication and collaboration with suppliers", "Optimized inventory management and order processing", "Immediate insight into supply chain dynamics", "Heightened efficiency and precision in transactions", "Enhanced vendor relationships and strategic alliances", "Decreased costs and lead times"],
    vendorBenefitIcons: ["person.3.fill", "shippingbox.fill", "eye.fill", "checkmark.circle.fill", "link.circle.fill", "banknote.fill"],
    customerTitle: "Customer Portal For Fashion",
    customerDesc: "A Customer Portal acts as an entry point to tailored experiences, facilitating seamless interaction, order management, and feedback collection.",
    customerBenefits: ["Delivers tailored shopping experiences and personalized recommendations", "Grants self-service access to order tracking and account management", "Elevates customer satisfaction and loyalty", "Enables targeted marketing initiatives and promotional campaigns", "Stimulates repeat purchases and augments lifetime customer value"],
    customerBenefitIcons: ["sparkles", "magnifyingglass", "heart.fill", "bell.fill", "arrow.clockwise.circle.fill"],
    employeeTitle: "Employee Portal For Fashion",
    employeeDesc: "The Employee Intranet Portal fosters a unified organizational culture within a fashion enterprise.",
    employeeBenefits: ["Enhanced communication — seamless interaction among team members", "Improved collaboration — stimulates teamwork and innovation", "Streamlined processes — optimizes workflows and operational efficiency", "Boosted morale — cultivates a sense of belonging and engagement", "Elevated productivity — swift access to critical tools and resources"],
    employeeBenefitIcons: ["bubble.left.and.bubble.right.fill", "person.3.fill", "gearshape.fill", "person.crop.circle.fill", "bolt.fill"],
    departments: ["Customer Service", "Sales & Marketing", "Supply Chain & Logistics", "Human Resources", "Finance", "Product Development", "IT & Technical Support"],
    relatedBlogs: [("Fashion Industry: Harnessing the Impact of Self-Service Portals", "Fashion"), ("Vendor Portals: Accelerating Growth and Efficiency in Fashion Enterprises", "Vendor Portal"), ("Maximizing Fashion Industry Success: The Transformative Outcomes of Employee Portals", "Employee Portal")]
)

let industryFoodBeverages = IndustrySolution(
    name: "Food & Beverages",
    tagline: "Self-Service Portals optimise operational workflows, elevate customer satisfaction, and drive operational efficiency.",
    overview: "Self-Service Portals present food and beverage enterprises with a strategic avenue to refine customer engagements, furnishing convenient avenues for order processing, inquiries, and feedback.",
    accentColor: Color(red: 0.12, green: 0.52, blue: 0.44),
    icon: "fork.knife",
    vendorTitle: "Vendor Portal For F&B",
    vendorDesc: "Vendor Portals facilitate enhanced communication and collaboration between food and beverage enterprises and their suppliers.",
    vendorBenefits: ["Optimizes procurement procedures, boosting efficiency and trimming expenses", "Promotes transparent communication between the company and vendors", "Empowers real-time monitoring of orders and inventory status", "Enhances collaboration and fortifies partnerships with suppliers", "Elevates transaction precision and ensures adherence to agreements"],
    vendorBenefitIcons: ["cart.fill", "bubble.left.fill", "eye.fill", "link.circle.fill", "checkmark.seal.fill"],
    customerTitle: "Customer Portal For F&B",
    customerDesc: "A Customer Portal tailored for food and beverage enterprises facilitates effortless engagement, empowering patrons to place orders, monitor shipments, and offer feedback.",
    customerBenefits: ["Augmented customer satisfaction via seamless interactions", "Elevated customer loyalty and retention rates", "Streamlined processes for order placement and tracking", "Efficient mechanism for gathering valuable feedback", "Enhanced transparency and trustworthiness", "Facilitation of growth and scalability opportunities"],
    customerBenefitIcons: ["person.crop.circle.fill", "heart.fill", "shippingbox.fill", "star.fill", "eye.fill", "chart.bar.fill"],
    employeeTitle: "Employee Portal For F&B",
    employeeDesc: "An Employee Intranet Portal empowers food and beverage enterprises by enabling smooth communication, collaboration, and knowledge exchange.",
    employeeBenefits: ["Augmented internal communication and collaboration capabilities", "Centralized availability of company policies, procedures, and resources", "Refined employee onboarding and training workflows", "Effective dissemination of updates, news, and announcements", "Encouragement of cross-departmental knowledge exchange and teamwork", "Amplified organizational efficiency and productivity levels"],
    employeeBenefitIcons: ["bubble.left.and.bubble.right.fill", "doc.fill", "graduationcap.fill", "newspaper.fill", "person.3.fill", "bolt.fill"],
    departments: ["Customer Service", "Sales & Marketing", "Supply Chain Management", "Human Resources", "Finance & Accounting", "Product Development", "Quality Assurance & Compliance"],
    relatedBlogs: [("Leveraging Vendor Portals for Growth in the Food and Beverage Industry", "Vendor Portal"), ("The Transformative Role of Self-Service Portals in Food and Beverage Companies", "Strategy"), ("Why Should Food and Beverage Companies Prioritize Employee Portals?", "Employee Portal")]
)
