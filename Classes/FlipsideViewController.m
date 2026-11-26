//
//  FlipsideViewController.m
//  Love.fm
//
//  Created by Julian Krenge on 13.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import "FlipsideViewController.h"
#import "GlobalVariables.h"
#import "Utilities.h"
#import "ASIHTTPRequest.h"
#import "InfoParser.h"



@implementation FlipsideViewController

@synthesize delegate;

@synthesize txt_username;
@synthesize txt_password;



- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor viewFlipsideBackgroundColor];
	
	GlobalVariables *myGlobalVariables = [GlobalVariables sharedInstance];
	NSLog([NSString stringWithFormat:@"restored username: %@", [myGlobalVariables lfm_username]]);
	txt_username.text = [myGlobalVariables lfm_username];
	txt_password.text =	[myGlobalVariables lfm_password];
}


- (IBAction)safeCredentials:(id)sender {
	[self authAndSafe];
}

- (void)authAndSafe {
	HUD = [[MBProgressHUD alloc] initWithView:self.view];
    [self.view addSubview:HUD];
    HUD.labelText = @"Authenticating";
	[HUD show:1];
	
	GlobalVariables *myGlobalVariables = [GlobalVariables sharedInstance];
	
	NSString *username = [NSString stringWithFormat:@"%@", txt_username.text];
	NSString *password = [NSString stringWithFormat:@"%@", txt_password.text];
	
	NSString *password_md5 = [Utilities returnMD5Hash:password];
	
	NSLog([NSString stringWithFormat:@"saved: %@ / %@", username, password_md5]);
	
	myGlobalVariables.lfm_username = username;
	myGlobalVariables.lfm_password = password_md5;
	
	NSUserDefaults *standardUserDefaults = [NSUserDefaults standardUserDefaults];
	
	if (standardUserDefaults) {
		[standardUserDefaults setObject:username forKey:@"username"];
		[standardUserDefaults setObject:password_md5 forKey:@"password"];
		[standardUserDefaults synchronize];
	}
	
	NSLog(@"trying to get session token");
	
	NSString *URL_base = @"http://ws.audioscrobbler.com/2.0/";
	NSString *URL_method = @"?method=auth.getMobileSession";
	NSString *URL_username = [NSString stringWithFormat:@"&username=%@", username];
	NSString *tmp_authToken = [username stringByAppendingString:password_md5];
	NSString *URL_authToken = [NSString stringWithFormat:@"&authToken=%@", [Utilities returnMD5Hash:tmp_authToken]];
	NSString *URL_APIkey = @"&api_key=YOUR_LASTFM_API_KEY";
	NSString *tmp_APIsig = [NSString stringWithFormat:@"api_keyYOUR_LASTFM_API_KEYauthToken%@methodauth.getMobileSessionusername%@YOUR_LASTFM_SHARED_SECRET", [Utilities returnMD5Hash:tmp_authToken], username];
	NSString *URL_APIsig = [NSString stringWithFormat:@"&api_sig=%@", [Utilities returnMD5Hash:tmp_APIsig]];
	
	//api signature = md5("api_keyxxxxxxxxauthTokenxxxxxxxmethodauth.getMobileSessionmysecret")
	
	NSString *URL_full = [[[[[URL_base stringByAppendingString:URL_method] stringByAppendingString:URL_username] stringByAppendingString:URL_authToken] stringByAppendingString:URL_APIkey] stringByAppendingString:URL_APIsig];
	NSURL *url = [NSURL URLWithString:URL_full];
	
	NSLog(URL_full);
	
	ASIHTTPRequest *request = [ASIHTTPRequest requestWithURL:url];
	[request setDelegate:self];
	[request startAsynchronous];
}
				  
- (void)requestFinished:(ASIHTTPRequest *)request
{
	NSLog(@"finished request");

	NSString *responseString = [request responseString];
	NSLog(responseString);
	
	NSData* responseData = [responseString dataUsingEncoding:NSUTF8StringEncoding];
	
	InfoParser* parser = [[InfoParser alloc] retain];
	[parser init];
	[parser getSessionToken:responseData];
	
	NSCharacterSet *trimmer = [[NSCharacterSet whitespaceAndNewlineCharacterSet] retain];
	NSString *sessiontoken = [[parser sessionToken] stringByTrimmingCharactersInSet:trimmer];
	NSLog([NSString stringWithFormat:@"Flipside ViewController: %@", sessiontoken]);
	
	GlobalVariables *myGlobalVariables = [GlobalVariables sharedInstance];
	[myGlobalVariables setLfm_session:sessiontoken];
	
	[HUD hideUsingAnimation:1];
	
	if ([sessiontoken isEqualToString:@"none"]) {
		
		UIAlertView *alert_loved = [[UIAlertView alloc] initWithTitle:@"Last.fm" message:@"There has been a problem with your credentials. Please retry."
															 delegate:nil cancelButtonTitle:@"OK" otherButtonTitles: nil];
		[alert_loved show];
		[alert_loved release];
		
	} else {
		NSUserDefaults *standardUserDefaults = [NSUserDefaults standardUserDefaults];
		
		if (standardUserDefaults) {
			[standardUserDefaults setObject:sessiontoken forKey:@"session"];
			[standardUserDefaults synchronize];
		}
		
		[self.delegate flipsideViewControllerDidFinish:self];	
	}
}
				  
				  
				  
				  
- (void)requestFailed:(ASIHTTPRequest *)request
{
	NSError *error = [request error];
	NSLog(error);
}


- (IBAction)done:(id)sender {
	[self.delegate flipsideViewControllerDidFinish:self];	
}


- (void)didReceiveMemoryWarning {
	// Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
	
	// Release any cached data, images, etc that aren't in use.
}


- (void)viewDidUnload {
	// Release any retained subviews of the main view.
	// e.g. self.myOutlet = nil;
}


/*
// Override to allow orientations other than the default portrait orientation.
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
	// Return YES for supported orientations
	return (interfaceOrientation == UIInterfaceOrientationPortrait);
}
*/

-(BOOL) textFieldShouldReturn:(UITextField*) textField {
	
	if ([textField isEqual:txt_password]) {
		NSLog(@"Done typing pw");
		
		[textField resignFirstResponder]; 
		[self authAndSafe];
		return YES;
	} else {
		NSLog(@"Done typing username");
		
		[txt_password becomeFirstResponder];
		return YES;
	}

	return NO;
	    
}


- (void)dealloc {
    [super dealloc];
}


@end
