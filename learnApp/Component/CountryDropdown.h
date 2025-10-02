//
//  CountryDropdown.h
//  learnApp
//
//  Created by Ringme on 2/10/25.
//

#import <IQDropDownTextField/IQDropDownTextField.h>

NS_ASSUME_NONNULL_BEGIN

@interface CountryDropdown : IQDropDownTextField<UIPickerViewDelegate, UIPickerViewDataSource>
@property (nonatomic, strong) NSArray<NSString *> *titles;   // Danh sách text
@property (nonatomic, strong) NSArray<NSString *> *icons;
@end

NS_ASSUME_NONNULL_END
