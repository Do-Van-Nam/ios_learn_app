//
//  ModalViewController.h
//  learnApp
//
//  Created by Ringme on 23/9/25.
//

#import <UIKit/UIKit.h>
#import "CoreData/CoreData.h"
typedef NS_ENUM(NSInteger, ModalType) {
    ModalTypeAdd,
    ModalTypeEdit
};
NS_ASSUME_NONNULL_BEGIN
@protocol ModalViewControllerDelegate <NSObject>
- (void)didAddNote;
@end

@interface ModalViewController : UIViewController
@property (nonatomic, assign) ModalType type;
@property (nonatomic, weak) NSManagedObject* note;
@property (nonatomic, weak) id<ModalViewControllerDelegate> delegate;
@end



NS_ASSUME_NONNULL_END
