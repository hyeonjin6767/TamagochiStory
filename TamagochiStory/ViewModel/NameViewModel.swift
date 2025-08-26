//
//  NameViewModel.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/23/25.
//

import Foundation
import RxSwift
import RxCocoa

class NameViewModel {
    
    static let userdefaultsKey = "대장님 이름"
    
    struct Input {
        
//        let getNinckname: ControlProperty<String>
    }
    
    let getNinckname: BehaviorSubject<String> = BehaviorSubject(value: "")
    
    struct Output {
        
        let nicknameOK: PublishSubject<Bool>
        let nicknameNotOK: PublishSubject<Bool>
    }
    
    init() {
        
    }
    
    private let disposeBag = DisposeBag()
    
    func transform(input: Input) -> Output {
        
        let validationTrue = PublishSubject<Bool>()
        let validationFalse = PublishSubject<Bool>()
        
        getNinckname
            .map { $0.count >= 2 && $0.count <= 8}
            .bind(with: self) { owner, check in
                validationTrue.onNext(check)
                let name = try! owner.getNinckname.value()
                print("닉네임트루 체크 : ", name, check, "저장 가능")
//                UserDefaults.standard.set(name, forKey: NameViewModel.userdefaultsKey)
//                print("======getNinckname=====")
//                print(UserDefaults.standard.string(forKey: NameViewModel.userdefaultsKey))
            }
            .disposed(by: disposeBag)
        
        getNinckname
            .map { $0.count < 2 || $0.count > 8}
            .bind(with: self) { owner, check in
                validationFalse.onNext(check)
                print("닉네임false 체크 : ", check)
            }
            .disposed(by: disposeBag)
        
        return Output(nicknameOK: validationTrue, nicknameNotOK: validationFalse)
    }
}
