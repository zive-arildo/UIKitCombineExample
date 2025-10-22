//
//  ImageLoader.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import UIKit
import Combine

final class ImageLoader {
    static let shared = ImageLoader()
    private let cache = NSCache<NSURL, UIImage>()
    private var requests = [NSURL: AnyPublisher<UIImage?, Never>]()
    private init() {}

    func imagePublisher(from url: URL) -> AnyPublisher<UIImage?, Never> {
        let nsurl = url as NSURL
        if let cached = cache.object(forKey: nsurl) {
            return Just(cached).eraseToAnyPublisher()
        }
        if let publisher = requests[nsurl] {
            return publisher
        }
        let publisher = URLSession.shared.dataTaskPublisher(for: url)
            .map { data, _ in UIImage(data: data) }
            .catch { _ in Just(nil) }
            .handleEvents(receiveOutput: { [weak self] image in
                if let img = image {
                    self?.cache.setObject(img, forKey: nsurl)
                }
            }, receiveCompletion: { [weak self] _ in
                self?.requests[nsurl] = nil
            })
            .subscribe(on: DispatchQueue.global(qos: .userInitiated))
            .receive(on: DispatchQueue.main)
            .share()
            .eraseToAnyPublisher()

        requests[nsurl] = publisher
        return publisher
    }
}
