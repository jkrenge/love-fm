//
//  InfoParser.h
//  Love.fm
//
//  Created by Julian Krenge on 15.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface InfoParser : NSObject <NSXMLParserDelegate> {
	
	NSMutableString *currentValue;
	BOOL elementCurrentlyProcessing;
	NSString *sessionToken;
	
}

@property (nonatomic, retain) NSMutableString *currentValue;
@property (nonatomic, retain) NSString *sessionToken;
@property BOOL elementCurrentlyProcessing;

- (BOOL)getSessionToken:(NSData *)data; 
- (id)init; 

-(void)parser:(NSXMLParser *)parser didStartElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName attributes:(NSDictionary *)attributeDict;
-(void)parser:(NSXMLParser *)parser foundCharacters:(NSString *)string;
-(void)parser:(NSXMLParser *)parser didEndElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qName;

@end
