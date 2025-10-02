//
//  CountryDropdown.m
//  learnApp
//
//  Created by Ringme on 2/10/25.
//

#import "CountryDropdown.h"

@implementation CountryDropdown

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/
- (UIView *)pickerView:(UIPickerView *)pickerView
            viewForRow:(NSInteger)row
          forComponent:(NSInteger)component
           reusingView:(UIView *)view {

    UIView *customView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, pickerView.frame.size.width, 40)];

    // Icon
    UIImageView *iconView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:self.icons[row]]];
    iconView.frame = CGRectMake(10, 5, 30, 30);
    iconView.contentMode = UIViewContentModeScaleAspectFit;
    [customView addSubview:iconView];

    // Label
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(50, 0, pickerView.frame.size.width - 60, 40)];
    label.text = self.titles[row];
    label.font = [UIFont systemFontOfSize:16];
    [customView addSubview:label];

    return customView;
}

- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    return self.titles.count;
}

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 1;
}
@end
