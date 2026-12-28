//
//  GGViewController.m
//  GGWebViewJavascriptBridge
//
//  Created by github6022244 on 03/27/2026.
//  Copyright (c) 2026 github6022244. All rights reserved.
//

#import "GGViewController.h"
#import <WebKit/WebKit.h>
#import <GGWebViewJavascriptBridge/WKWebViewJavascriptBridge.h>

@interface GGViewController () <WKNavigationDelegate>
@property (nonatomic, strong) WKWebView *webView;
@property (nonatomic, strong) WKWebViewJavascriptBridge *bridge;
@end

@implementation GGViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.whiteColor;
    self.title = @"WKWebViewJavascriptBridge 测试";
    
    [self setupWebView];
    [self setupBridge];
    
    // ✅ 加载bundle里的html文件，这是这个库唯一稳定方式
    NSURL *htmlURL = [[NSBundle mainBundle] URLForResource:@"test" withExtension:@"html"];
    if (htmlURL) {
        [self.webView loadFileURL:htmlURL allowingReadAccessToURL:htmlURL];
    }
    
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"OC调JS" style:UIBarButtonItemStylePlain target:self action:@selector(ocCallJSAction)];
}

- (void)setupWebView {
    WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];
    config.preferences.javaScriptEnabled = YES;
    self.webView = [[WKWebView alloc] initWithFrame:CGRectZero configuration:config];
    [self.view addSubview:self.webView];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.webView.frame = CGRectMake(0.f, self.view.safeAreaInsets.top,
                                    self.view.frame.size.width,
                                    self.view.frame.size.height - self.view.safeAreaInsets.top - self.view.safeAreaInsets.bottom);
}

- (void)setupBridge {
    [WKWebViewJavascriptBridge enableLogging];
    _bridge = [WKWebViewJavascriptBridge bridgeForWebView:self.webView];
    [_bridge setWebViewDelegate:self];
    
    __weak __typeof(self)weakSelf = self;
    [_bridge registerHandler:@"jsCallOc" handler:^(id data, WVJBResponseCallback responseCallback) {
        NSLog(@"✅ OC收到JS数据：%@", [weakSelf readableJSON:data]);
        NSString *msg = data[@"msg"] ?: @"";
        NSString *resp = [NSString stringWithFormat:@"OC应答：%@", msg];
        responseCallback(resp);
    }];
}

- (void)ocCallJSAction {
    [_bridge callHandler:@"ocCallJs" data:@"【原生主动推送消息】" responseCallback:^(id responseData) {
        NSLog(@"✅ OC调用JS完成，JS回调：%@", responseData);
    }];
}

#pragma mark - WKNavigationDelegate
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    NSLog(@"页面加载完成");
}

- (NSString *)readableJSON:(id)obj {
    if (!obj) return @"nil";
    NSError *err;
    NSData *data = [NSJSONSerialization dataWithJSONObject:obj options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys error:&err];
    if (err || !data) {
        return [obj description];
    }
    // 重点：NSString initWithData 会直接解码成可见中文，不再输出 \U
    NSString *str = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    return str ?: [obj description];
}


@end
