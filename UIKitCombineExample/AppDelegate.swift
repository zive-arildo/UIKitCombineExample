//
//  AppDelegate.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)
        let nav = UINavigationController(rootViewController: RepositoriesViewController())
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
        return true
    }
}
