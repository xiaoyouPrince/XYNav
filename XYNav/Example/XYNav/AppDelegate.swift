//
//  AppDelegate.swift
//  XYNav
//
//  Created by xiaoyouPrince on 09/15/2021.
//  Copyright (c) 2021 xiaoyouPrince. All rights reserved.
//

import UIKit
import XYNav

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        let app = UINavigationBar.appearance()
        app.titleTextAttributes = [.foregroundColor: UIColor.yellow]


//        XYNavigationController.setDefaultBackImage(UIImage(named: "ic_risk_tip_close")!)
//        XYNavigationController.setDefaultBackImage(UIImage(named: "icon_back")!)
        XYNavigationController.nav_setGlobal(showClassNameInNavbar: true, navBarTintColor: .systemPink)

//        UINavigationBar.appearance().compactScrollEdgeAppearance = UINavigationBarAppearance()

//        UINavigationBar.appearance().barTintColor = .red
//        UINavigationBar.appearance().tintColor = .cyan

        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
    }
}


extension UIColor {

    @objc static public func xy_getColor(hex: Int) -> UIColor {
        let r = ((CGFloat)(hex >> 16 & 0xFF))
        let g = ((CGFloat)(hex >> 8 & 0xFF))
        let b = ((CGFloat)(hex & 0xFF))
        let color = UIColor(red: r/255.0, green: g/255.0, blue: b/255.0, alpha: 1.0)
        return color
    }
}
