//
//  TrackParser.m
//  Love.fm
//
//  Created by Julian Krenge on 15.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import "TrackParser.h"
#import "LastFMTrack.h"


@implementation TrackParser

@synthesize currentValue;
@synthesize track;
@synthesize elementCurrentlyProcessing;
@synthesize sizeCurrentlyProcessing;

- (id)initWithTrack:(LastFMTrack *)thisTrack{
    if (self = [super init]) {
		[self setTrack:thisTrack];
		[self setElementCurrentlyProcessing:NO];
    }
    
    return self;
}



- (BOOL)convertToTrack:(NSData *)data {
	NSXMLParser *parser = [[NSXMLParser alloc] initWithData:data];
	[parser setDelegate:self];
	[parser setShouldProcessNamespaces:NO];
	[parser setShouldReportNamespacePrefixes:NO];
	[parser setShouldResolveExternalEntities:NO];
	
//	NSURL *url = [NSURL URLWithString:@"http://ws.audioscrobbler.com/2.0/?method=user.getrecenttracks&user=shanokee&api_key=YOUR_LASTFM_API_KEY&limit=1"];
//	NSXMLParser *parser = [[NSXMLParser alloc] initWithContentsOfURL:url];
	
	[[self track] setTrackInterpret:@""];
	[[self track] setTrackTitle:@""];
	[[self track] setTrackAlbum:@""];
	
	[parser setDelegate:self];
	[parser parse];
	
	[parser setDelegate:nil];
	[parser release];
	return YES;
}

-(void)parser:(NSXMLParser *)parser didStartElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName attributes:(NSDictionary *)attributeDict {
    if ([elementName isEqualToString:@"track"]) {
		NSString *nowPlaying = [attributeDict objectForKey:@"nowplaying"];
		if ( [nowPlaying isEqualToString:@"true"] ) {
			[self setElementCurrentlyProcessing:YES];
		}
    }
	
	if (self.elementCurrentlyProcessing) {
		if ([elementName isEqualToString:@"image"]) {
			NSString *size = [attributeDict objectForKey:@"size"];
			
			NSLog([NSString stringWithFormat:@"image! size=%@", size]);
			
			if ([size isEqualToString:@"extralarge"]) {
				[self setSizeCurrentlyProcessing:YES];
				NSLog([NSString stringWithFormat:@"started tracing cover url: %d", self.sizeCurrentlyProcessing]);
			}
		}
	}
}

-(void)parser:(NSXMLParser *)parser foundCharacters:(NSString *)string {
    if (!currentValue) currentValue = [[NSMutableString alloc] init];
    [currentValue appendString:string];
}

-(void)parser:(NSXMLParser *)parser didEndElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qName {
	if ([elementName isEqualToString:@"track"]) [self setElementCurrentlyProcessing:NO]; 
	
	if (self.elementCurrentlyProcessing) {
		
		if ([elementName isEqualToString:@"name"]) {
			[[self track] setTrackTitle:currentValue];
			NSLog(@"Got Title");
		}
		
		if ([elementName isEqualToString:@"artist"]) {
			[[self track] setTrackInterpret:currentValue];
			NSLog(@"Read Artist");
		}
		
		if ([elementName isEqualToString:@"album"]) {
			[[self track] setTrackAlbum:currentValue];
			NSLog(@"Saved Album");
		}
		
		if ([elementName isEqualToString:@"image"]) {
			NSLog([NSString stringWithFormat:@"ended image: %d", self.sizeCurrentlyProcessing]);
			
			if (self.sizeCurrentlyProcessing) {
				[[self track] setTrackCoverURL:currentValue];
				NSLog([NSString stringWithFormat:@"Retrieved cover URL: %@", currentValue]);
			}
		}
		
	}
	
	if ([elementName isEqualToString:@"image"]) [self setSizeCurrentlyProcessing:NO];
	
	[currentValue release];
	currentValue = nil;
}



-(void)dealloc{
    [currentValue release];
    [track release];
    [super dealloc];
}

@end
