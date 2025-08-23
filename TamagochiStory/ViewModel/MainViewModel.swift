//
//  MainViewModel.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/23/25.
//

import Foundation
import RxSwift
import RxCocoa

class MainViewModel {
    
    struct Input {
        
         //질문: 0. UserDefaults는 뷰모델에서는 왜 저장이 안될까 1. 바인드안에 이프문 사용가능? 2.형변환시에 orEmpty해줬는데도 옵셔널 처리를 꼭 해줘야하는 이유 3. BehaviorRelay를 사용했더니 value값이 안넘어옴?
    }
    
    let getRiceNum: BehaviorSubject<String> = BehaviorSubject(value: "")
    let getWaterNum: BehaviorSubject<String> = BehaviorSubject(value: "")

    var count = 0
    
    struct Output {
        
        let riceCheck: PublishSubject<String>
        let waterCheck: PublishRelay<String>
        let levelCheck: BehaviorSubject<Int>
    }
    
    init() {
        
    }
    
    private let disposeBag = DisposeBag()
    
    func transform(input: Input) -> Output {
        
        let riceResult = PublishSubject<String>()
        let waterResult = PublishRelay<String>()
        let levelResult = BehaviorSubject(value: 0)
        
        getRiceNum
            .map{ (Int($0) ?? 0) < 50 }
            .bind(with: self) { owner, rice in
                if rice {
                    let num = try! owner.getRiceNum.value()
                    owner.count += (Int(num) ?? 0)
                    riceResult.onNext(String(owner.count))
                    print("전달된 밥알 갯수 : ", num, "쌓이고 있는 밥알 갯수 : ", owner.count)
                } else {
                    riceResult.onNext("")
                }
            }
            .disposed(by: disposeBag)
        
        getWaterNum
            .map{ (Int($0) ?? 0) < 100 }
            .bind(with: self) { owner, water in
                if water {
                    let num = try! owner.getWaterNum.value()
                    owner.count += (Int(num) ?? 0)
                    waterResult.accept(String(owner.count))
                    print("전달된 밥알 갯수 : ", num, "쌓이고 있는 밥알 갯수 : ", owner.count)
                } else {
                    waterResult.accept("")
                }
            }
            .disposed(by: disposeBag)
        
        Observable
            .zip(getRiceNum, getWaterNum)
            .map{ ((Int($0) ?? 0) < 50) && ((Int($1) ?? 0) < 100) }
            .bind(with: self) { owner, level in
//                if level {
                let rice = try! owner.getRiceNum.value()
                let water = try! owner.getWaterNum.value()
                print("레벨체크 확인용 : \(rice) , \(water)")
                levelResult.onNext(owner.levelChecking(rice: rice, water: water))
            }
            .disposed(by: disposeBag)
    
        return Output(riceCheck: riceResult, waterCheck: waterResult, levelCheck: levelResult)
    }
    
    func levelChecking(rice: String, water: String) -> Int {
        let level = ((Int(rice) ?? 0) / 5) + ((Int(water) ?? 0) / 2)
        let result = level / 10
        if result <= 10 {
            return result
        } else {
            return 10
        }
    }
}
