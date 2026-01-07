//
//  AppModel.swift
//  SketupTry
//
//  Created by apple on 1/7/26.
//

import SwiftUI

/// Maintains app-wide state
@MainActor
@Observable
class AppModel {
    let immersiveSpaceID = "ImmersiveSpace"
    enum ImmersiveSpaceState {
        case closed
        case inTransition
        case open
    }
    var immersiveSpaceState = ImmersiveSpaceState.closed
    
    // USD 모델 관리
    enum USDModel: String, CaseIterable {
        case model2_5m = "2_5m"
        case model5m = "5m"
        case model10m = "10m"
        
        var displayName: String {
            switch self {
            case .model2_5m: return "2.5m 모델"
            case .model5m: return "5m 모델"
            case .model10m: return "10m 모델"
            }
        }
    }
    
    var selectedModel: USDModel? = nil
}
