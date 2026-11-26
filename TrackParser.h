//
//  TrackParser.h
//  Love.fm
//
//  Created by Julian Krenge on 15.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LastFMTrack.h"

@class Constants;
@class Track;


@interface TrackParser : NSObject <NSXMLParserDelegate> {
	
	NSMutableString *currentValue;
	BOOL elementCurrentlyProcessing;
	BOOL sizeCurrentlyProcessing;
	LastFMTrack *track;
	
}

@property (nonatomic, retain) NSMutableString *currentValue;
@property (nonatomic, retain) LastFMTrack *track;
@property BOOL elementCurrentlyProcessing;
@property BOOL sizeCurrentlyProcessing;

- (BOOL)convertToTrack:(NSData *)data; 
- (id)initWithTrack:(LastFMTrack *)thisTrack; 

-(void)parser:(NSXMLParser *)parser didStartElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName attributes:(NSDictionary *)attributeDict;
-(void)parser:(NSXMLParser *)parser foundCharacters:(NSString *)string;
-(void)parser:(NSXMLParser *)parser didEndElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qName;

@end
