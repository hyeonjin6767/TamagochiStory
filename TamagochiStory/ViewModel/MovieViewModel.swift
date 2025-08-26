//
//  MovieViewModel.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/26/25.
//

import Foundation
import RxSwift
import RxCocoa

final class MovieViewModel: ViewModelProtocol {
   
    struct Input {
        
        let searchBarTapped: ControlEvent<Void>
        let searchBarText: ControlProperty<String>
    }
    
    let disposeBag = DisposeBag()
    
    struct Output {
        
        let resultList: PublishSubject<[MovieName]>
        let resultAlert: PublishSubject<Bool>
    }
    
    func transform(input: Input) -> Output {
        
        let list = PublishSubject<[MovieName]>()
        let alert = PublishSubject<Bool>()
        
        input.searchBarTapped
            .withLatestFrom(input.searchBarText)
            .distinctUntilChanged()
            .flatMap { input in
                CustomObservable.getMovie(query: input)
                    .catch { _ in
                        return Observable.never()
                    }
            }
            .subscribe(with: self) { owner, name in
                print("onNext", name)
                
                switch name {
                    
                case .success(let value):
                    list.onNext(value.boxOfficeResult.dailyBoxOfficeList)
                case .failure(let error):
                    print("에러 발생", error)
                    // 인터넷 단절
                    alert.onNext(true)
                }
                
                
            } onError: { owner, error in
                print("onError", error)
            } onCompleted: { owner in
                print("onCompleted")
            } onDisposed: { owner in
                print("onDisposed")
            }
            .disposed(by: disposeBag)
        
        
        return Output(resultList: list, resultAlert: alert)
    }
    
    
}
