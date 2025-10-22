//
//  SceneDelegate.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        let nav = UINavigationController(rootViewController: RepositoriesViewController())
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
    }
}
