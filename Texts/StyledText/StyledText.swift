//
//  StyledText.swift
//  Texts
//
//  Created by Volnei Foss on 26/08/25.
//

import SwiftUI

class StyleViewModel: ObservableObject {
    enum Style {
        case heading, subhead, body, caption, error, link
        
        var font: Font {
            switch self {
            case .heading: return .system(size: 28, weight: .bold)
            case .subhead: return .system(size: 20, weight: .semibold)
            case .body: return .system(size: 14, weight: .regular)
            case .caption: return .system(size: 12, weight: .semibold)
            case .error: return .system(size: 14, weight: .regular)
            case .link: return .system(size: 14, weight: .regular)
            }
        }
        
        var color: Color {
            switch self {
            case .heading: return .primary
            case .subhead: return .secondary
            case .body: return .primary
            case .caption: return .secondary
            case .error: return .red
            case .link: return .blue
            }
        }
        
        var isUnderline: Bool {
            self == .link
        }
    }
    
    @Published var selectedStyle: Style
    @Published var text: String
    @Published var callback: (() -> Void)?
    
    
    init(text: String, selectedStyle: Style = .body, callback: (() -> Void)? = nil) {
        self.text = text
        self.selectedStyle = selectedStyle
        self.callback = callback
        
    }
}

struct StyledText: View {
    
    @ObservedObject var viewModel: StyleViewModel
    
    var body: some View {
        Text(viewModel.text)
            .font(viewModel.selectedStyle.font)
            .foregroundStyle(viewModel.selectedStyle.color)
            .underline(viewModel.selectedStyle.isUnderline)
            .onTapGesture {
                if viewModel.selectedStyle == .link {
                    viewModel.callback?()
                }
            }
    }
}

#Preview {
    VStack(spacing: 12) {
        StyledText(viewModel: StyleViewModel(text: "Heading", selectedStyle: .heading))
        StyledText(viewModel: StyleViewModel(text: "Subhead", selectedStyle: .subhead))
        StyledText(viewModel: StyleViewModel(text: "Body text", selectedStyle: .body))
        StyledText(viewModel: StyleViewModel(text: "Caption", selectedStyle: .caption))
        StyledText(viewModel: StyleViewModel(text: "Error message", selectedStyle: .error))
        StyledText(viewModel: StyleViewModel(text: "Link", selectedStyle: .link) {
            print("Link clicked")
        })
    }
    .padding()
}
