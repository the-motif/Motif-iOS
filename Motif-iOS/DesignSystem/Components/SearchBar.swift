//
//  SearchBar.swift
//  Motif-iOS
//
//  Created by dev on 12/4/26.
//

import UIKit

import SnapKit
import Then

final class SearchBar: UIView, UITextFieldDelegate {
    
    private let searchImageView = UIImageView()
    private let textField = UITextField()
    private let clearButton = UIButton()
    
    var onChangeText: ((String) -> Void)?
    var text: String {
        get { textField.text ?? "" }
        set {
            textField.text = newValue
            updateClearButton()
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUI()
        setLayout()
        addActions()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addActions() {
        textField.delegate = self
        textField.addTarget(self, action: #selector(textDidChange), for: .editingChanged)
        clearButton.addTarget(self, action: #selector(clearButtonTapped), for: .touchUpInside)
    }
    
    @objc
    private func clearButtonTapped() {
        text = ""
        onChangeText?("")
    }
    
    @objc
    private func textDidChange() {
           updateClearButton()
           guard textField.markedTextRange == nil else { return }
           onChangeText?(text)
       }
    
    private func updateClearButton() {
        clearButton.isHidden = text.isEmpty
    }
    
    private func setUI() {
        searchImageView.do {
            $0.image = UIImage(resource: .icSearch)
        }
        
        self.do {
            $0.layer.cornerRadius = 8
            $0.clipsToBounds = true
            $0.backgroundColor = AppColor.Surface.card
        }
        
        clearButton.do {
            $0.setImage(UIImage(resource: .icClose), for: .normal)
            $0.isHidden = true
        }
    }
    
    private func setLayout() {
        addSubview(searchImageView)
        addSubview(textField)
        addSubview(clearButton)
        
        self.snp.makeConstraints {
            $0.height.equalTo(48)
        }
        
        searchImageView.snp.makeConstraints {
            $0.leading.equalToSuperview().inset(14)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(20)
        }

        clearButton.snp.makeConstraints {
            $0.trailing.equalToSuperview().inset(14)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(20)
        }

        textField.snp.makeConstraints {
            $0.leading.equalTo(searchImageView.snp.trailing).offset(10)
            $0.trailing.equalTo(clearButton.snp.leading).offset(-10)
            $0.verticalEdges.equalToSuperview()
        }
        
    }
    
}
