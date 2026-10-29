//
//  SceneDelegate.swift
//  XYNav
//
//  Created by xiaoyouPrince on 09/15/2021.
//  Copyright (c) 2021 xiaoyouPrince. All rights reserved.
//

import UIKit
import XYNav

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)
        self.window = window

        // MARK:  - 创建方式1，直接 navVC，无 tabbarVC
        let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "ViewController")
        let nav = XYNavigationController(rootViewController: vc)
        let tabbar = UITabBarController()
        tabbar.viewControllers = [nav]
        window.rootViewController = tabbar
        window.makeKeyAndVisible()

        DispatchQueue.main.asyncAfter(deadline: .now() + 3, execute: {
            print(tabbar.tabBar.bounds)
            tabbar.tabBar.items?.first?.badgeValue = "会话"
        })

        // MARK:  - 创建方式2，直接从 stroyBoard 中加载 navVC。此方式甚至无需导入头文件
        // UIStoryboard 直接创建，直接使用 sb 亦可
//        let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "xynav")
//        window.rootViewController = vc

        // MARK:  - 创建方式3，直接 navVC，创建 tabbarVC
//        let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "ViewController")
//        let tabVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "tabVC")
//        let nav = XYNavigationController(rootViewController: vc)
//        nav.title = "Root"
//        nav.tabBarItem.image = UIImage(named: "ic_tab_msg_pre_old")
//        tabVC.addChild(nav)
//        window.rootViewController = tabVC
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
    }
}
