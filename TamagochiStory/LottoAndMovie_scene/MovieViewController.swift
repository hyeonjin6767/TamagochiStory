//
//  MovieViewController.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/26/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa
import Alamofire
import Toast

class MovieViewController: UIViewController {

    let searchBar = UISearchBar()
    let tableView = UITableView()
    
    let disposeBag = DisposeBag()

    let list: BehaviorRelay<[MovieName]> = BehaviorRelay(value: [])
    
    let viewModel = MovieViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        bind()
    }
    
    private func bind() {
        
        
//        let a = searchBar.rx.searchButtonClicked
//        let b = searchBar.rx.text.orEmpty
        
        let input = MovieViewModel.Input(searchBarTapped: searchBar.rx.searchButtonClicked, searchBarText: searchBar.rx.text.orEmpty)
        let output = viewModel.transform(input: input)
        
        output.resultAlert
            .bind(with: self) { owner, show in
                if show {
                    owner.view.makeToast("오류가 발생했습니다", duration: 3.0, position: .center)
//                    owner.showAlert(title: "", message: "오류가 발생했습니다", ok: "확인")

                }
            }
            .disposed(by: disposeBag)
        
        
        output.resultList
            .bind(to: tableView.rx.items(cellIdentifier: MovieTableViewCell.identifier, cellType: MovieTableViewCell.self)) {
                (row, element, cell) in
                print("row : ", row )
                cell.movieTitle.text = element.movieNm
            }
            .disposed(by: disposeBag)
        
        
        
//        list
//            .bind(to: tableView.rx.items(cellIdentifier: MovieTableViewCell.identifier, cellType: MovieTableViewCell.self)) {
//                (row, element, cell) in
//                print("row : ", row )
//                cell.movieTitle.text = element.movieNm
//            }
//            .disposed(by: disposeBag)
//        
        
//        searchBar.rx.searchButtonClicked
//            .withLatestFrom(searchBar.rx.text.orEmpty)
//            .distinctUntilChanged()
//            .flatMap { input in
//                CustomObservable.getMovie(query: input)
        
//            }
//            .subscribe(with: self) { owner, name in
//                print("onNext", name)
//                
//                owner.list.accept(name.boxOfficeResult.dailyBoxOfficeList)
//                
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
        
        view.addSubview(searchBar)
        view.addSubview(tableView)
        
        searchBar.backgroundColor = .systemGray2
        searchBar.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(50)
        }
        
        tableView.register(MovieTableViewCell.self, forCellReuseIdentifier: MovieTableViewCell.identifier)
        tableView.backgroundColor = .systemGreen
        tableView.rowHeight = 100
        tableView.snp.makeConstraints { make in
            make.top.equalTo(searchBar.snp.bottom)
            make.horizontalEdges.equalToSuperview()
            make.bottom.equalToSuperview()
        }
    }

}
