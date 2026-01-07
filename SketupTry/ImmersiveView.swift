//
//  ImmersiveView.swift
//  SketupTry
//
//  Created by apple on 1/7/26.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ImmersiveView: View {
    @Environment(AppModel.self) var appModel

    @MainActor
    private func loadSelectedModel(to content: RealityViewContent) async {
        guard let selectedModel = appModel.selectedModel else { return }
        
        if let modelEntity = try? await Entity(named: selectedModel.rawValue, in: realityKitContentBundle) {
            modelEntity.name = selectedModel.rawValue
            modelEntity.position = [0, 0, -2] // 사용자로부터 2m 앞에 배치
            content.add(modelEntity)
        }
    }

    var body: some View {
        RealityView { content in
            // 기본 이머시브 환경 로드 (배경, 조명 등)
            if let immersiveContentEntity = try? await Entity(named: "Immersive", in: realityKitContentBundle) {
                content.add(immersiveContentEntity)
            }
            
            // 선택된 USD 모델 로드
            await loadSelectedModel(to: content)
        }
        .onAppear {
            appModel.immersiveSpaceState = .open
        }
        .onDisappear {
            appModel.immersiveSpaceState = .closed
        }
    }
}

#Preview(immersionStyle: .full) {
    ImmersiveView()
        .environment(AppModel())
}
