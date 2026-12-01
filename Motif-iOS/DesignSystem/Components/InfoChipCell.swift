//
//  InfoChipCell.swift
//  Motif-iOS
//
//  Created by dev on 12/1/26.
//

import UIKit

import SnapKit
import Then

final class InfoChipCell: UICollectionViewCell {
    
    static let identifier: String = "InfoChipCell"
    
    private let titleLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setUI()
        setLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setUI() {
        titleLabel.do {
            $0.font = AppFont.labelSmall
            $0.textColor = AppColor.Text.secondary
            $0.numberOfLines = 1
        }
        
        contentView.do {
            $0.backgroundColor = AppColor.Surface.card
            $0.layer.cornerRadius = 4
        }
    }
    
    private func setLayout() {
        contentView.addSubview(titleLabel)
        
        titleLabel.snp.makeConstraints {
            $0.horizontalEdges.equalToSuperview().inset(8)
            $0.verticalEdges.equalToSuperview().inset(4)
        }
    }
        
    
    func configure(text: String) {
        titleLabel.text = text
    }
}
