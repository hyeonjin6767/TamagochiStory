//
//  ViewModelProtocol.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/26/25.
//

import Foundation

protocol ViewModelProtocol {
    
    associatedtype Input
    associatedtype Output
    
    func transform(input: Input) -> Output
    
}
