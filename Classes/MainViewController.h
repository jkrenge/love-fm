//
//  MainViewController.h
//  Love.fm
//
//  Created by Julian Krenge on 13.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import "FlipsideViewController.h"
#import <CoreData/CoreData.h>
#import "LastFMTrack.h"

@class EGOImageView;

@interface MainViewController : UIViewController <FlipsideViewControllerDelegate> {
    NSManagedObjectContext *managedObjectContext;
	
	NSString *baseURL;
	NSString *APIkey;
	
	LastFMTrack *song;
	
	Boolean *lfmGetTrack;
	Boolean *lfmPostLove;
	
	@private EGOImageView* imageView;
	@private EGOImageView* gloss;
}

@property (nonatomic, retain) NSManagedObjectContext *managedObjectContext;

@property(nonatomic, retain) IBOutlet UILabel *lbl_interpret;
@property(nonatomic, retain) IBOutlet UILabel *lbl_titel;
@property(nonatomic, retain) IBOutlet UILabel *lbl_album;
@property(nonatomic, retain) IBOutlet UIImageView *img_cover;

- (IBAction)showInfo:(id)sender;
- (IBAction)loveSong:(id)sender;
- (IBAction)refresh:(id)sender;

- (void)startLoadingSongs;
- (void)getLastFMSession;

@end
