//
//  LottoViewController.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/25/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa
import Alamofire

class LottoViewController: UIViewController {

    let lottoDate = UITextField()
    let lottoButton = UIButton()
    let lottoLabel = UILabel()
    
    let disposeBag = DisposeBag()
    
    let viewModel = LottoViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        bind()
    }
    
    private func bind() {
        
        
//        let a = lottoButton.rx.tap
//        let a = lottoDate.rx.text.orEmpty
        
        let input = LottoViewModel.Input(buttonTapped: lottoButton.rx.tap, inputDate: lottoDate.rx.text.orEmpty)
        let output = viewModel.transform(input: input)
        
        output.resultText
            .bind(with: self) { owner, text in
                owner.lottoLabel.text = text
            }
            .disposed(by: disposeBag)
        
        
        
//        lottoButton.rx.tap
//            .withLatestFrom(lottoDate.rx.text.orEmpty)
//            .distinctUntilChanged()
//            .flatMap { input in
//                CustomObservable.getLotto(query: input)
//            }
//            .subscribe(with: self) { owner, value in
//                print("로또 onNext", value)
//                
//                let text = "\(value.drwtNo1) | \(value.drwtNo2) | \(value.drwtNo3) | \(value.drwtNo4) | \(value.drwtNo5) | \(value.drwtNo6) + \(value.bnusNo)"
//                owner.lottoLabel.text = text
//
//            } onError: { owner, error in
//                print("onError", error)
//            } onCompleted: { owner in
//                print("onCompleted")
//            } onDisposed: { owner in
//                print("onDisposed")
//            }
//            .disposed(by: disposeBag)

   
        
        
//            .bind(with: self) { owner, movie in
//                movie
//                    .bind(with: self) { owner, data in
//                        var response = owner.list.value
//                        response.append(data)
//                        owner.list.accept(response)
//                    }
//                    .disposed(by: owner.disposeBag)
//                
//            }
//            .disposed(by: disposeBag)
        
        
//            .subscribe(with: self) { owner, name in
//                var response = owner.list.value
//                response.append(contentsOf: name)
//                owner.list.accept(response)
//            } onError: { owner, error in
//                print("onError", error)
//            } onCompleted: { owner in
//                print("onCompleted")
//            } onDisposed: { owner in
//                print("onDisposed")
//            }
//            .disposed(by: disposeBag)
          

        
    }
    
    private func configure() {
        view.backgroundColor = .white
        view.addSubview(lottoDate)
        view.addSubview(lottoButton)
        view.addSubview(lottoLabel)
        
        
//        navigationItem.titleView = searchBar
         
        lottoDate.placeholder = "로또 회차를 입력해주세요"
        lottoDate.backgroundColor = .systemGray
        lottoDate.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(50)
        }
        
        lottoButton.setTitle("Lotto Button", for: .normal)
        lottoButton.backgroundColor = .systemGray3
        lottoButton.snp.makeConstraints { make in
            make.top.equalTo(lottoDate.snp.bottom)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(50)
        }
        
        lottoLabel.backgroundColor = .systemGray4
        lottoLabel.snp.makeConstraints { make in
            make.top.equalTo(lottoButton.snp.bottom)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(50)
        }
        
       
    }
}
