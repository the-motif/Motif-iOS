//
//  MainButton.swift
//  Motif-iOS
//
//  Created by dev on 11/30/26.
//

import UIKit

import SnapKit

final class MainButton: UIButton {

    enum AppButtonType {
        case primary, accent, secondary, text
    }

    // MARK: - Initializer

    init(title: String, style: AppButtonType) {
        super.init(frame: .zero)
        configuration = self.makeConfiguration(title: title, type: style)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override var intrinsicContentSize: CGSize {
        CGSize(width: super.intrinsicContentSize.width, height: 48)
    }

    // MARK: - Configuration

    private func makeConfiguration(title: String, type: AppButtonType) -> UIButton.Configuration {
        var config: UIButton.Configuration

        switch type {
        case .primary:
            config = .filled()
            config.baseBackgroundColor = AppColor.Brand.black
            config.baseForegroundColor = .white
        case .accent:
            config = .filled()
            config.baseBackgroundColor = AppColor.Brand.blue
            config.baseForegroundColor = .white
        case .secondary:
            config = .plain()
            config.baseForegroundColor = AppColor.Text.primary
            config.background.strokeColor = AppColor.Border.strong
            config.background.strokeWidth = 1
        case .text:
            config = .plain()
            config.baseForegroundColor = AppColor.Text.primary
        }

        config.title = title
        config.cornerStyle = .fixed
        config.background.cornerRadius = AppRadius.medium
        config.titleTextAttributesTransformer = .init { incoming in
            var outgoing = incoming
            outgoing.font = AppFont.labelMedium
            return outgoing
        }
        return config
    }
}

#Preview {
    MainButton(title: "구매하기", style: .primary)
}
