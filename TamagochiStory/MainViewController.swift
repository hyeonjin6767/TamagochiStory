//
//  MainViewController.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/22/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa

class MainViewController: UIViewController {

    let settingButton = {
        let button = UIBarButtonItem(image: UIImage(systemName: "person.circle"), style: .plain, target: nil, action: nil)
        return button
    }()
    let bubbleImageView = {
        let imageview = UIImageView()
        imageview.backgroundColor = .clear
        imageview.image = UIImage(named: "bubble")
        return imageview
    }()
    let bubbleLable = {
        let label = UILabel()
        label.backgroundColor = .clear
        label.text = "임시 텍스트"
        label.textAlignment = .center
        return label
    }()
    let storyShowImageView = {
        let imageview = UIImageView()
        imageview.backgroundColor = .lightGray
        return imageview
    }()
    let titleLabel = {
        let label = UILabel()
        label.backgroundColor = .brown
        return label
    }()
    let resultLabel = {
        let label = UILabel()
        label.backgroundColor = .systemPurple
        return label
    }()
    let riceCountTextF = {
        let textfield = UITextField()
        textfield.backgroundColor = .cyan
        return textfield
    }()
    let waterCountTextF = {
        let textfield = UITextField()
        textfield.backgroundColor = .cyan
        return textfield
    }()
    let riceButton = {
        let button = UIButton()
        button.backgroundColor = .green
        return button
    }()
    let waterButton = {
        let button = UIButton()
        button.backgroundColor = .green
        return button
    }()
    
    private let disposeBag = DisposeBag()
    let viewModel = MainViewModel()
    var levelResult = 0
    var riceResult = 0
    var waterResult = 0
    let randomImage = ["","","",]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "Tamagotchi")
        navigationItem.rightBarButtonItem = settingButton
        configure()
        bind()
        
        if let name = UserDefaults.standard.string(forKey: NameViewModel.userdefaultsKey) {
            navigationItem.title = "\(name)님의 다마고치"
        }
        if let image = UserDefaults.standard.string(forKey: "image") {
            print("저장된 이미지 확인 : ", image)
            storyShowImageView.image = UIImage(named: image)
        } else {
            storyShowImageView.image = UIImage(named: "1-1")
        }
        
        Observable.combineLatest(
            riceCountTextF.rx.controlEvent(.editingDidEndOnExit),
            waterCountTextF.rx.controlEvent(.editingDidEndOnExit)
        )
        .bind(with: self) { owner, _ in
            owner.riceCountTextF.resignFirstResponder()
        }
        .disposed(by: disposeBag)
        
         //첫사용자 테스트용
//        UserDefaults.standard.removeObject(forKey: NameViewModel.userdefaultsKey)
//        UserDefaults.standard.removeObject(forKey: "rice")
//        UserDefaults.standard.removeObject(forKey: "water")
//        UserDefaults.standard.removeObject(forKey: "level")
//        UserDefaults.standard.removeObject(forKey: "image")

        
        if let rice = UserDefaults.standard.value(forKey: "rice"),
           let water = UserDefaults.standard.value(forKey: "water"),
           let level = UserDefaults.standard.value(forKey: "level") {
            print("뷰컨에서 저장된 값 확인 -- ", rice, water, level)
            levelResult = level as! Int
            riceResult = rice as! Int
            waterResult = water as! Int
            resultLabel.text = "LV\(levelResult) * 밥알 \(riceResult)개 * 물방울 \(waterResult)개"
        }
        
    }
    
    func bind() {
        
        let input = MainViewModel.Input()
        let output = viewModel.transform(input: input)
        
        riceButton.rx.tap
            .bind(with: self) { owner, count in
                print("밥먹기 버튼 눌림")
                owner.viewModel.getRiceNum.onNext(owner.riceCountTextF.text!)
                owner.resultLabel.text = "LV\(owner.levelResult) * 밥알 \(owner.riceResult)개 * 물방울 \(owner.waterResult)개"
                if owner.levelResult == 10 {
                    owner.levelResult = 9
                }
                print("랜덤이미지 체크 : 1-\(owner.levelResult)")
                owner.storyShowImageView.image = UIImage(named: "1-\(owner.levelResult)")
                UserDefaults.standard.set("1-\(owner.levelResult)", forKey: "image")
            }
            .disposed(by: disposeBag)
        
        waterButton.rx.tap
            .bind(with: self) { owner, count in
                print("물먹기 버튼 눌림")
                owner.viewModel.getWaterNum.onNext(owner.waterCountTextF.text!)
                owner.resultLabel.text = "LV\(owner.levelResult) * 밥알 \(owner.riceResult)개 * 물방울 \(owner.waterResult)개"
                if owner.levelResult == 10 {
                    owner.levelResult = 9
                }
                print("랜덤이미지 체크 : 1-\(owner.levelResult)")
                owner.storyShowImageView.image = UIImage(named: "1-\(owner.levelResult)")
                UserDefaults.standard.set("1-\(owner.levelResult)", forKey: "image")

            }
            .disposed(by: disposeBag)
        
        output.riceCheck
            .bind(with: self) { owner, result in
                if result == "" {
                    owner.showAlert(title: "", message: "밥은 한번에 99개까지 먹을 수 있습니다", ok: "확인")
                } else {
                    owner.riceResult = Int(result) ?? 0
                    UserDefaults.standard.set(owner.riceResult, forKey: "rice")
                }
            }
            .disposed(by: disposeBag)
        
        output.waterCheck
            .bind(with: self) { owner, result in
                if result == "" {
                    owner.showAlert(title: "", message: "물은 한번에 49개까지 마실 수 있습니다", ok: "확인")
                } else {
                    owner.waterResult = Int(result) ?? 0
                    UserDefaults.standard.set(owner.waterResult, forKey: "water")
                }
            }
            .disposed(by: disposeBag)

        output.levelCheck
            .bind(with: self) { owner, result in
                owner.levelResult = result
                UserDefaults.standard.set(owner.levelResult, forKey: "level")
            }
            .disposed(by: disposeBag)
        
        resultLabel.text = "LV\(levelResult) * 밥알 \(riceResult)개 * 물방울 \(waterResult)개"
        
        settingButton.rx.tap
            .bind(with: self) { owner, _ in
                print("세팅버튼 눌림")
                let vc = SettingViewController()
                owner.navigationController?.pushViewController(vc, animated: true)
            }
            .disposed(by: disposeBag)

    }
    
    private func configure() {
        view.addSubview(bubbleImageView)
        view.addSubview(bubbleLable)
        view.addSubview(storyShowImageView)
        view.addSubview(titleLabel)
        view.addSubview(resultLabel)
        view.addSubview(riceCountTextF)
        view.addSubview(riceButton)
        view.addSubview(waterCountTextF)
        view.addSubview(waterButton)
        
        bubbleImageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(50)
            make.centerX.equalTo(view.safeAreaLayoutGuide)
            make.height.equalTo(150)
            make.width.equalTo(150)
        }
        bubbleLable.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(50)
            make.centerX.equalTo(view.safeAreaLayoutGuide)
            make.height.equalTo(150)
            make.width.equalTo(150)
        }
        storyShowImageView.snp.makeConstraints { make in
            make.top.equalTo(bubbleLable.snp.bottom).offset(5)
            make.centerX.equalTo(view.safeAreaLayoutGuide)
            make.height.equalTo(150)
            make.width.equalTo(150)
        }
        resultLabel.snp.makeConstraints { make in
            make.top.equalTo(storyShowImageView.snp.bottom).offset(5)
            make.centerX.equalTo(view.safeAreaLayoutGuide)
            make.width.equalTo(250)
        }
        riceCountTextF.snp.makeConstraints { make in
            make.top.equalTo(resultLabel.snp.bottom).offset(5)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(100)
            make.right.equalTo(riceButton.snp.left).offset(-10)
            make.height.equalTo(30)
            make.width.equalTo(100)
        }
        riceButton.snp.makeConstraints { make in
            make.top.equalTo(resultLabel.snp.bottom).offset(5)
            make.left.equalTo(riceCountTextF.snp.right)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(100)
            make.height.equalTo(30)
            make.width.equalTo(50)
        }
        waterCountTextF.snp.makeConstraints { make in
            make.top.equalTo(riceCountTextF.snp.bottom).offset(5)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(100)
            make.right.equalTo(waterButton.snp.left).offset(-10)
            make.height.equalTo(30)
            make.width.equalTo(100)
        }
        waterButton.snp.makeConstraints { make in
            make.top.equalTo(riceButton.snp.bottom).offset(5)
            make.left.equalTo(waterCountTextF.snp.right)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(100)
            make.height.equalTo(30)
            make.width.equalTo(50)
        }
    }

}
