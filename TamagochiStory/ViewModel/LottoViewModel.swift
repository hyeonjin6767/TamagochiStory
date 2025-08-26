//
//  LottoViewModel.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/26/25.
//

import Foundation
import RxSwift
import RxCocoa
 
final class LottoViewModel: ViewModelProtocol {
    
    struct Input {
        
        let buttonTapped: ControlEvent<Void>
        let inputDate: ControlProperty<String>
    }
    
    let disposeBag = DisposeBag()
    
    struct Output {
        
        let resultText: PublishSubject<String>
    }
    
    func transform(input: Input) -> Output {
        
        var result = PublishSubject<String>()
        
        input.buttonTapped
            .withLatestFrom(input.inputDate)
            .distinctUntilChanged()
            .flatMap { input in
                CustomObservable.getLotto(query: input)
                    .catchAndReturn(Result.success(Lotto(drwtNo6: 0, drwtNo4: 0, drwtNo5: 0, bnusNo: 0, drwtNo2: 0, drwtNo3: 0, drwtNo1: 0)))
            }
            .subscribe(with: self) { owner, value in
                print("로또 onNext", value)
                
                
                switch value {
                    
                case .success(let value):
                    let text = "\(value.drwtNo1) | \(value.drwtNo2) | \(value.drwtNo3) | \(value.drwtNo4) | \(value.drwtNo5) | \(value.drwtNo6) + \(value.bnusNo)"
                    result.onNext(text)
                case .failure(let error):
                    print("에러 발생 : ", error)

                }
                
                
            } onError: { owner, error in
                print("onError", error)
            } onCompleted: { owner in
                print("onCompleted")
            } onDisposed: { owner in
                print("onDisposed")
            }
            .disposed(by: disposeBag)
        
        return Output(resultText: result)

    }
}
