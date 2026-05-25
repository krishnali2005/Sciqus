//
//  IndustrySolutionViewModel.swift
//  Sciqus

import SwiftUI
import Observation

@Observable
final class IndustrySolutionViewModel {

    var selectedPortalIndex = 0

    let portalTabs = ["Vendor", "Customer", "Employee"]
    let solution: IndustrySolution

    init(solution: IndustrySolution) {
        self.solution = solution
    }

    var portalTitle: String {
        switch selectedPortalIndex {
        case 0: return solution.vendorTitle
        case 1: return solution.customerTitle
        default: return solution.employeeTitle
        }
    }

    var portalDesc: String {
        switch selectedPortalIndex {
        case 0: return solution.vendorDesc
        case 1: return solution.customerDesc
        default: return solution.employeeDesc
        }
    }

    var portalBenefits: [String] {
        switch selectedPortalIndex {
        case 0: return solution.vendorBenefits
        case 1: return solution.customerBenefits
        default: return solution.employeeBenefits
        }
    }

    var portalIcons: [String] {
        switch selectedPortalIndex {
        case 0: return solution.vendorBenefitIcons
        case 1: return solution.customerBenefitIcons
        default: return solution.employeeBenefitIcons
        }
    }
}
