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
        borderRice.backgroundColor = UIColor.gray.cgColor
        textfield.layer.addSublayer(borderRice)
        textfield.textAlignment = .left
        return textfield
    }()
    
//    let conditionLabel = {
//        let label = UILabel()
//        label.backgroundColor = .lightGray
//        return label
//    }()
    
    let rightButton = {
        let button = UIBarButtonItem(title: "저장", style: .plain, target: nil, action: nil)
        return button
    }
    
    private let disposeBag = DisposeBag()
    let viewModel = NameViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        navigationItem.rightBarButtonItem = rightButton()

        configureLayout()
        bind()
        
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let nickname = UserDefaults.standard.value(forKey: NameViewModel.userdefaultsKey) {
            print("저장된 이름 있음 : ", nickname as! String)
        }
    }
    
    func bind() {
        
//        let a = navigationItem.rightBarButtonItem!.rx.tap
//        let a = nameTextF.rx.text.orEmpty
        
        let input = NameViewModel.Input()
        let output = viewModel.transform(input: input)
        
        navigationItem.rightBarButtonItem!.rx.tap
            .bind(with: self) { owner, _ in
                print("이름 저장 버튼 클릭")
                owner.viewModel.getNinckname.onNext(owner.nameTextF.text!)
            }
            .disposed(by: disposeBag)
        
        output.nicknameOK
            .bind(with: self) { owner, check in
                print("nicknameOK : ", check)
                if check {
//                    UserDefaults.standard.set(owner.nameTextF.text!, forKey: NameViewModel.userdefaultsKey)
                    owner.showAlert(title: "", message: "대장 이름이 저장되었습니다", ok: "확인")
                }
            }
            .disposed(by: disposeBag)
        
        output.nicknameNotOK
            .bind(with: self) { owner, check in
                print("nicknameNotOK : ", check)
                if check {
                    owner.showAlert(title: "", message: "대장 이름은 2글자 이상 6글자 이하까지 가능합니다.", ok: "다시 입력")
                }
            }
            .disposed(by: disposeBag)
        
    }
    
    func configureLayout() {
        
        view.addSubview(nameTextF)
//        view.addSubview(conditionLabel)
        
        nameTextF.snp.makeConstraints { make in
            make.horizontalEdges.top.equalTo(view.safeAreaLayoutGuide).inset(10)
        }
//        conditionLabel.snp.makeConstraints { make in
//            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(10)
//            make.top.equalTo(nameTextF.snp.bottom).offset(5)
//            make.height.equalTo(20)
//        }
    }
}
