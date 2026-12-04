//
//  TagView.swift
//  Motif-iOS
//
//  Created by dev on 12/4/26.
//

import UIKit

import SnapKit
import Then

final class TagView: UIView {
    
    private let titleLabel = UILabel()
    
    var onTap: (() -> Void)?
    var isSelected: Bool = false {
        didSet {
            updateUI()
        }
    }

    init(title: String) {
        super.init(frame: .zero)
        setUI()
        setLayout()
        setTitle(title: title)
        addGesture()
        updateUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(didTap))
        addGestureRecognizer(tapGesture)
    }
    
    @objc
    private func didTap() {
        onTap?()
    }
    
    private func updateUI() {
        layer.borderColor = isSelected ? AppColor.Brand.black.cgColor : AppColor.Border.subtle.cgColor
        titleLabel.textColor = isSelected ? AppColor.Text.primary : AppColor.Text.secondary
    }
    
    private func setTitle(title: String) {
        titleLabel.text = title
    }
    
    private func setUI() {
        self.addSubview(titleLabel)
        
        titleLabel.do {
            $0.font = AppFont.bodySmall
            $0.textColor = AppColor.Text.secondary
        }
        
        self.do {
            $0.layer.cornerRadius = 6
            $0.layer.borderWidth = 1
            $0.layer.borderColor = AppColor.Border.subtle.cgColor
        }
    }
    
    private func setLayout() {
        titleLabel.snp.makeConstraints {
            $0.horizontalEdges.equalToSuperview().inset(10)
            $0.verticalEdges.equalToSuperview().inset(6)
        }
    }
    
}
