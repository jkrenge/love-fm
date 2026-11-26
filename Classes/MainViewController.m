//
//  MainViewController.m
//  Love.fm
//
//  Created by Julian Krenge on 13.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import "MainViewController.h"
#import "ASIHTTPRequest.h"
#import "ASIFormDataRequest.h"
#import "LastFMTrack.h"
#import "TrackParser.h"
#import "EGOImageView.h"
#import "GlobalVariables.h"
#import "Utilities.h"


@implementation MainViewController

@synthesize managedObjectContext;

@synthesize lbl_interpret;
@synthesize lbl_titel;
@synthesize lbl_album;
@synthesize img_cover;


 // Implement viewDidLoad to do additional setup after loading the view, typically from a nib.
- (void)viewDidLoad {
    [super viewDidLoad];
	
	NSUserDefaults *standardUserDefaults = [NSUserDefaults standardUserDefaults];
	NSString *username = nil;
	NSString *password = nil;
	NSString *session = nil;
	
	if (standardUserDefaults) {
	
		username = [standardUserDefaults objectForKey:@"username"];
		password = [standardUserDefaults objectForKey:@"password"];
		session = [standardUserDefaults objectForKey:@"session"];
		
	}
	
	GlobalVariables *myGlobalVariables = [GlobalVariables sharedInstance];
	myGlobalVariables.lfm_username = username;
	myGlobalVariables.lfm_password = password;
	myGlobalVariables.lfm_session = session;
	
	baseURL = @"http://ws.audioscrobbler.com/2.0/";
	APIkey = @"&api_key=YOUR_LASTFM_API_KEY";
	
	song = [[LastFMTrack alloc] retain];
	
	lfmGetTrack = NO;
	lfmPostLove = NO;
	
	[self startLoadingSongs];
}


- (void)startLoadingSongs
{
	lfmGetTrack = YES;
	
	GlobalVariables *myGlobalVariables = [GlobalVariables sharedInstance];
//	NSString *username = [NSString stringWithFormat:[myGlobalVariables getLastFMUsername]];
	NSString *username = [myGlobalVariables lfm_username];
	
	NSLog([NSString stringWithFormat:@"User: %@", username]);
	
	NSString *temp = [NSString stringWithFormat:@"%@?method=user.getrecenttracks&user=%@&limit=1%@", baseURL, username, APIkey];
	NSURL *url = [NSURL URLWithString:temp];
	ASIHTTPRequest *request = [ASIHTTPRequest requestWithURL:url];
	[request setDelegate:self];
	[request startAsynchronous];
}

- (void)getLastFMSession
{

}



- (void)requestFinished:(ASIHTTPRequest *)request
{
	NSLog(@"finished request");
	
	if (lfmGetTrack) {
		NSString *responseString = [request responseString];
		NSLog(responseString);
		
		NSData* responseData = [responseString dataUsingEncoding:NSUTF8StringEncoding];
		
		TrackParser* parser = [[TrackParser alloc] retain];
		[parser initWithTrack:song];
		[parser convertToTrack:responseData];
		
		NSCharacterSet *trimmer = [[NSCharacterSet whitespaceAndNewlineCharacterSet] retain];
		
		song.trackInterpret = [song.trackInterpret stringByTrimmingCharactersInSet:trimmer];
		song.trackTitle = [song.trackTitle stringByTrimmingCharactersInSet:trimmer];
		song.trackAlbum = [song.trackAlbum stringByTrimmingCharactersInSet:trimmer];
		song.trackCoverURL = [song.trackCoverURL stringByTrimmingCharactersInSet:trimmer];
		
		if ([song.trackInterpret isEqualToString:@""]) {
			song.trackInterpret = [NSString stringWithFormat:@"Currently"];
			song.trackTitle = [NSString stringWithFormat:@"nothing playing..."];
			song.trackAlbum = [NSString stringWithFormat:@""];
		}
		
		lbl_interpret.text = song.trackInterpret;
		lbl_titel.text = song.trackTitle;
		lbl_album.text = song.trackAlbum;
	
		imageView = [[EGOImageView alloc] initWithPlaceholderImage:[UIImage imageNamed:@"empty.png"]];
		imageView.frame = CGRectMake(73.0f, 138.0f, 190.0f, 178.0f);
		[self.view addSubview:imageView];
	
		gloss = [[EGOImageView alloc] initWithPlaceholderImage:[UIImage imageNamed:@"CD_overlay.png"]];
		gloss.frame = CGRectMake(44.0f, 128.0f, 232.0f, 198.0f);
		[self.view addSubview:gloss];
	
	
		NSLog(song.trackCoverURL);
		imageView.imageURL = [NSURL URLWithString:song.trackCoverURL];
		
		lfmGetTrack = NO;
	}
	
	else if (lfmPostLove) {
		NSString *responseString = [request responseString];
		NSLog(responseString);
		
		//<?xml version="1.0" encoding="utf-8"?>
		//<lfm status="ok">
		
		NSString *check = [responseString substringFromIndex:40];
		check = [check substringToIndex:15];
		NSLog(check);
		
		if ([check isEqualToString:@"lfm status=\"ok\""]) {
			
			UIAlertView *alert_loved = [[UIAlertView alloc] initWithTitle:@"Last.fm" message:@"Der Song wurde erfolgreich geliebt."
																 delegate:nil cancelButtonTitle:@"OK" otherButtonTitles: nil];
			[alert_loved show];
			[alert_loved release];
			
		} else {
			
			UIAlertView *alert_loved = [[UIAlertView alloc] initWithTitle:@"Last.fm" message:@"Fehler!"
																 delegate:nil cancelButtonTitle:@"OK" otherButtonTitles: nil];
			[alert_loved show];
			[alert_loved release];
			
		}
		
		lfmPostLove = NO;
	}
}




- (void)requestFailed:(ASIHTTPRequest *)request
{
	NSError *error = [request error];
	NSLog(error);
}



- (IBAction)loveSong:(id)sender {
	
	lfmPostLove = YES;
	
	GlobalVariables *myGlobalVariables = [GlobalVariables sharedInstance];
	NSString *sessiontoken = [myGlobalVariables lfm_session];
	
	NSURL *url = [NSURL URLWithString:baseURL];
	ASIFormDataRequest *request = [ASIFormDataRequest requestWithURL:url];
	
	//	Params
	//	track (Required) : A track name (utf8 encoded)
	//	artist (Required) : An artist name (utf8 encoded)
	//	api_key (Required) : A Last.fm API key.
	//	api_sig (Required) : A Last.fm method signature. See authentication for more information.
	//	sk (Required) : A session key generated by authenticating a user via the authentication protocol.
	
	[request addPostValue:@"YOUR_LASTFM_API_KEY" forKey:@"api_key"];
	[request addPostValue:song.trackInterpret forKey:@"artist"];	
	[request addPostValue:@"track.love" forKey:@"method"];
	[request addPostValue:sessiontoken forKey:@"sk"];
	[request addPostValue:song.trackTitle forKey:@"track"];
	
	NSString *tmp_APIsig = [NSString stringWithFormat:@"api_keyYOUR_LASTFM_API_KEYartist%@methodtrack.lovesk%@track%@YOUR_LASTFM_SHARED_SECRET", song.trackInterpret, sessiontoken, song.trackTitle];
	NSString *URL_APIsig = [Utilities returnMD5Hash:tmp_APIsig];
	
	[request addPostValue:URL_APIsig forKey:@"api_sig"];
	
	[request setDelegate:self];
	[request startAsynchronous];
}
	
- (IBAction)refresh:(id)sender {
	
	[self startLoadingSongs];
	
}



 // Implement viewWillAppear: to do additional setup before the view is presented. You might, for example, fetch objects from the managed object context if necessary.
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
}

- (void)flipsideViewControllerDidFinish:(FlipsideViewController *)controller {
    
    [self dismissModalViewControllerAnimated:YES];
}


- (IBAction)showInfo:(id)sender {    
    
    FlipsideViewController *controller = [[FlipsideViewController alloc] initWithNibName:@"FlipsideView" bundle:nil];
    controller.delegate = self;
    
    controller.modalTransitionStyle = UIModalTransitionStyleFlipHorizontal;
    [self presentModalViewController:controller animated:YES];
    
    [controller release];
}


- (void)didReceiveMemoryWarning {
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc. that aren't in use.
}


- (void)viewDidUnload {
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}


/*
 // Override to allow orientations other than the default portrait orientation.
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // Return YES for supported orientations.
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}
 */


- (void)dealloc {
    [managedObjectContext release];
    [super dealloc];
}


@end
