//
//  ContentView.swift
//  SketupTry
//
//  Created by apple on 1/7/26.
//

import SwiftUI
import RealityKit

struct ContentView: View {
    @Environment(AppModel.self) private var appModel

    var body: some View {
        VStack(spacing: 30) {
            Text("USD 모델 뷰어")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()
            
            Text("이머시브에서 보고 싶은 모델을 선택하세요:")
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            VStack(spacing: 15) {
                ForEach(AppModel.USDModel.allCases, id: \.self) { model in
                    Button {
                        appModel.selectedModel = model
                    } label: {
                        HStack {
                            Text(model.displayName)
                                .font(.title2)
                                .fontWeight(.medium)
                            
                            Spacer()
                            
                            if appModel.selectedModel == model {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                                    .font(.title2)
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(appModel.selectedModel == model ? Color.blue.opacity(0.1) : Color.gray.opacity(0.1))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(appModel.selectedModel == model ? Color.blue : Color.clear, lineWidth: 2)
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal)
            
            Spacer()
            
            if appModel.selectedModel != nil {
                ToggleImmersiveSpaceButton()
                    .padding()
            }
        }
        .padding()
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
        .environment(AppModel())
}
