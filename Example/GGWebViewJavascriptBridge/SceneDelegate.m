//
//  SceneDelegate.m
//  GGWebViewJavascriptBridge_Example
//
//  Created by GG on 2026/12/28.
//  Copyright © 2026 github6022244. All rights reserved.
//

#import "SceneDelegate.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    // Main.storyboard 会自动加载VC，这里**什么都不用写**
    // 如果你后面要取当前windowScene、顶层VC就在这里拿scene
}

- (void)sceneDidDisconnect:(UIScene *)scene {}
- (void)sceneDidBecomeActive:(UIScene *)scene {}
- (void)sceneWillResignActive:(UIScene *)scene {}
- (void)sceneWillEnterForeground:(UIScene *)scene {}
- (void)sceneDidEnterBackground:(UIScene *)scene {}

@end

