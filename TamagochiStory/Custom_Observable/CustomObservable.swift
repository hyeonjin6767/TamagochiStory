//
//  CustomObservable.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/25/25.
//

import Foundation
import RxSwift
import Alamofire

struct Lotto: Decodable {
    
    let drwtNo6: Int
    let drwtNo4: Int
    let drwtNo5: Int
    let bnusNo: Int
    let drwtNo2: Int
    let drwtNo3: Int
    let drwtNo1: Int

}

struct Movie: Decodable {
    let boxOfficeResult: BoxOffice
}

struct BoxOffice: Decodable {
    let dailyBoxOfficeList: [MovieName]
}

struct MovieName: Decodable {
    let movieNm: String
}

final class CustomObservable {
    
    // result 타입으로 변경
    static func getMovie(query: String) -> Observable<Result<Movie, Error>> {
        
        return Observable<Result<Movie, Error>>.create { observer in
            
            let url = "http://www.kobis.or.kr/kobisopenapi/webservice/rest/boxoffice/searchDailyBoxOfficeList.json?key=a8f5d0105c1b678cf97bf63edfde6acb&targetDt=\(query)"
            
            AF.request(url).responseDecodable(of: Movie.self) { response in
                switch response.result {
                case .success(let value):
                    print("영화 통신 결과값 : ",value)
                    
                    observer.onNext(.success(value))
                    observer.onCompleted()
                    
                case .failure(let error):
                    print("error가 궁금 : ",error)
                    observer.onNext(.failure(error))
                }
            }
            return Disposables.create()
        }
  
    }
    
    
    
    // result 타입으로 변경
    static func getLotto(query: String) -> Observable<Result<Lotto, Error>> {
        return Observable<Result<Lotto, Error>>.create { observer in
            let url = "https://www.dhlottery.co.kr/common.do?method=getLottoNumber&drwNo=\(query)"
            AF.request(url).responseDecodable(of: Lotto.self) { response in
                switch response.result {
                case .success(let value):
                    print("로또 통신 결과값 : ",value)
                    
                    observer.onNext(.success(value))
                    observer.onCompleted()
                    
                case .failure(let error):
                    print("error가 궁금 : ",error)
                    observer.onNext(.failure(error))
                }
            }
            return Disposables.create()
        }
    }
    
    
    
    
//    static func getLotto(query: String) -> Observable<Lotto> {
//        return Observable<Lotto>.create { observer in
//            let url = "https://www.dhlottery.co.kr/common.do?method=getLottoNumber&drwNo=\(query)"
//            AF.request(url).responseDecodable(of: Lotto.self) { response in
//                switch response.result {
//                case .success(let value):
//                    print("로또 통신 결과값 : ",value)
//                    
//                    observer.onNext(value)
//                    observer.onCompleted()
//                    
//                case .failure(let error):
//                    print(error)
//                }
//            }
//            return Disposables.create()
//        }
//    }
    
//    static func getMovie(query: String) -> Observable<Movie> {
//        
//        return Observable<Movie>.create { observer in
//            
//            let url = "http://www.kobis.or.kr/kobisopenapi/webservice/rest/boxoffice/searchDailyBoxOfficeList.json?key=a8f5d0105c1b678cf97bf63edfde6acb&targetDt=\(query)"
//            
//            AF.request(url).responseDecodable(of: Movie.self) { response in
//                switch response.result {
//                case .success(let value):
//                    print("영화 통신 결과값 : ",value)
//                    
////                    observer.onNext(value.boxOfficeResult.dailyBoxOfficeList)
//                    observer.onNext(value)
//                    observer.onCompleted()
//                    
//                case .failure(let error):
//                    print(error)
//                }
//            }
//            return Disposables.create()
//        }
//  
//    }
    

}
