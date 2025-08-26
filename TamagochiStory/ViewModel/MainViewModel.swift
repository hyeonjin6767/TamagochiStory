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
       
    }
//    let getRiceNum: PublishSubject<String> = PublishSubject()

    let getRiceNum: BehaviorSubject<String> = BehaviorSubject(value: "")
    let getWaterNum: BehaviorSubject<String> = BehaviorSubject(value: "")

    var riceCount = 0
    var waterCount = 0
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
        let levelResult = BehaviorSubject(value: 1)
        
        if let rice = UserDefaults.standard.value(forKey: "rice"),
           let water = UserDefaults.standard.value(forKey: "water"),
           let level = UserDefaults.standard.value(forKey: "level") {
            print("뷰모델에서 저장된 값 확인 -- ", rice, water, level)
            riceCount = rice as! Int
            waterCount = water as! Int
        }

        getRiceNum
            .map{ (Int($0) ?? 0) < 50 }
            .bind(with: self) { owner, rice in
                if rice {
                    var num = try! owner.getRiceNum.value()
                    print("처음 실행시 확인용 : ", owner.riceCount)
                    if num == "" {
                        num = "1"
                    }
                    owner.riceCount += (Int(num) ?? 0)
                    riceResult.onNext(String(owner.riceCount))
                    print("전달된 밥알 갯수 : ", num, "쌓이고 있는 밥알 갯수 : ", owner.riceCount)
                } else {
                    riceResult.onNext("")
                }
                owner.count += 1
            }
            .disposed(by: disposeBag)
        
        getWaterNum
                  .map { (Int($0) ?? 0) < 100 }
                  .bind(with: self) { owner, water in
                      if water {
                          var num = try! owner.getWaterNum.value()
                          if num == "" {
                              num = "1"
                          }
                          owner.waterCount += (Int(num) ?? 0)
                          waterResult.accept(String(owner.waterCount))
                          print("전달된 물방울 갯수 : ", num, "쌓이고 있는 물방울 갯수 : ", owner.waterCount)
                      } else {
                          waterResult.accept("")
                      }
                  }
                  .disposed(by: disposeBag)
        
       
        Observable
            .combineLatest(getRiceNum, getWaterNum)
            .map{ ((Int($0) ?? 0) < 50) && ((Int($1) ?? 0) < 100) }
            .bind(with: self) { owner, level in
                print("zip 레벨체크 확인용 : \(owner.riceCount) , \(owner.waterCount)")
                levelResult.onNext(owner.levelChecking(rice: Double(owner.riceCount), water: Double(owner.waterCount)))
            }
            .disposed(by: disposeBag)
    
        return Output(riceCheck: riceResult, waterCheck: waterResult, levelCheck: levelResult)
    }
    
    func levelChecking(rice: Double, water: Double) -> Int {
        let level = rice / 5.0 + water / 2.0
        print("가져가는 레벨값 확인: ", level)
        switch level {
        case ...20 : return 1
        case 20...30 : return 2
        case 30...40 : return 3
        case 40...50 : return 4
        case 50...60 : return 5
        case 60...70 : return 6
        case 70...80 : return 7
        case 80...90 : return 8
        case 90...100 : return 9
        case 100... : return 10
        default : return 0
        }
    }
}
