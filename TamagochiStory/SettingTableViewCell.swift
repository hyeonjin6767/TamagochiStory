//
//  SettingTableViewCell.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/23/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa

class SettingTableViewCell: UITableViewCell {

    static let identifier = "SettingTableViewCell"
    
    let appIconImageView = {
        let imageView = UIImageView()
        imageView.backgroundColor = .gray
        return imageView
    }()
    
    let settingListNameLabel = {
        let label = UILabel()
        return label
    }()
    
    let rightSideButton: UIButton = {
        let button = UIButton()
        button.backgroundColor = .brown
        return button
    }()
    
    var disposeBag = DisposeBag()
    
    override func prepareForReuse() {
        super.prepareForReuse()
        print(#function)
        
        rightSideButton.setTitle("", for: .normal) // 셀이 재사용될때 버튼의 타이틀은 재사용되지 않도록 조치!
        disposeBag = DisposeBag()
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        self.selectionStyle = .none
        configure()
        
      
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
     
    
    private func configure() {
        contentView.addSubview(appIconImageView)
        contentView.addSubview(settingListNameLabel)
        contentView.addSubview(rightSideButton)
        
        appIconImageView.snp.makeConstraints {
            $0.centerY.equalToSuperview()
            $0.leading.equalTo(20)
            $0.size.equalTo(20)
        }
        
        settingListNameLabel.snp.makeConstraints {
            $0.centerY.equalTo(appIconImageView)
            $0.leading.equalTo(appIconImageView.snp.trailing).offset(8)
            $0.trailing.equalTo(rightSideButton.snp.leading).offset(-8)
        }
        
        rightSideButton.snp.makeConstraints {
            $0.centerY.equalTo(appIconImageView)
            $0.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(20)
            $0.width.equalTo(60)
        }
    }
}
