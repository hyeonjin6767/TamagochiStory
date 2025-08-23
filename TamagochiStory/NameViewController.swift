//
//  NameViewController.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/22/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa

class NameViewController: UIViewController {

    let nameTextF = {
        let textfield = UITextField()
        textfield.backgroundColor = .systemBlue
        textfield.borderStyle = .none
        let borderRice = CALayer()
        borderRice.frame = CGRect(x: 0, y: textfield.frame.size.height-1, width: textfield.frame.width, height: 1)
        borderRice.backgroundColor = UIColor.systemGray.cgColor
        borderRice.backgroundColor = UIColor.systemGray.cgColor
        textfield.layer.addSublayer(borderRice)
        textfield.textAlignment = .left
        return textfield
    }()
    
    let conditionLabel = {
        let label = UILabel()
        label.backgroundColor = .lightGray
        return label
    }()
    
    let rightButton = {
        let button = UIBarButtonItem(title: "저장", style: .plain, target: nil, action: nil)
        return button
    }
    
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        navigationItem.rightBarButtonItem = rightButton()

        configureLayout()
        bind()
        
    }
    
    func bind() {
        
        navigationItem.rightBarButtonItem!.rx.tap
            .bind(with: self) { owner, _ in
                print("이름 저장 버튼 클릭")
                
            }
            .disposed(by: disposeBag)
        
        
        
        
        
    }
    

    func configureLayout() {
        
        view.addSubview(nameTextF)
        view.addSubview(conditionLabel)
        
        nameTextF.snp.makeConstraints { make in
            make.horizontalEdges.top.equalTo(view.safeAreaLayoutGuide).inset(10)
        }
        conditionLabel.snp.makeConstraints { make in
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(10)
            make.top.equalTo(nameTextF.snp.bottom).offset(5)
            make.height.equalTo(20)
        }
    }
}
