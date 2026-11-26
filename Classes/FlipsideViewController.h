//
//  FlipsideViewController.h
//  Love.fm
//
//  Created by Julian Krenge on 13.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "MBProgressHUD.h"

@protocol FlipsideViewControllerDelegate;


@interface FlipsideViewController : UIViewController <UITextFieldDelegate> {
	id <FlipsideViewControllerDelegate> delegate;
	
	MBProgressHUD *HUD;
}

@property(nonatomic, retain) IBOutlet UITextField *txt_username;
@property(nonatomic, retain) IBOutlet UITextField *txt_password;

@property (nonatomic, assign) id <FlipsideViewControllerDelegate> delegate;

- (IBAction)done:(id)sender;
- (IBAction)safeCredentials:(id)sender;

- (void)authAndSafe;

@end


@protocol FlipsideViewControllerDelegate
- (void)flipsideViewControllerDidFinish:(FlipsideViewController *)controller;
@end

