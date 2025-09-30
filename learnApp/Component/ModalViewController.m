//
//  ModalViewController.m
//  learnApp
//
//  Created by Ringme on 23/9/25.
//

#import "ModalViewController.h"
#import "UIKit/UIKit.h"
#import "../AppDelegate.h"



@interface ModalViewController ()
@property (nonatomic,strong) UITextField *textField;
@property (nonatomic,strong) NSUUID *noteId;
@end

@implementation ModalViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.noteId = [self.note valueForKey:@"id"];
    // Nền mờ
    self.view.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];
    
    UIView *box = [[UIView alloc]init];
    box.backgroundColor = [UIColor whiteColor];
    box.layer.cornerRadius = 20;
    box.layer.masksToBounds = YES;
    box.translatesAutoresizingMaskIntoConstraints = NO;
    
    [self.view addSubview:box];
    UILabel *title = [[UILabel alloc]init];
    
    if(self.type ==ModalTypeAdd){
        title.text = @"Them ghi chu";
        
    }else {
        title.text = @"Sua ghi chu";
    }
    
    title.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:title];
    
    self.textField  = [[UITextField alloc]init];
    self.textField.translatesAutoresizingMaskIntoConstraints = NO;
    self.textField.borderStyle = UITextBorderStyleRoundedRect;
    self.textField.placeholder = @"Nhập note...";
    NSString *noteContent = [self.note valueForKey:@"content"];
    if(![noteContent isEqualToString:@""]) self.textField.text = noteContent;
    self.textField.textColor = [UIColor blackColor];
    self.textField.backgroundColor = [UIColor whiteColor];
    self.textField.font = [UIFont systemFontOfSize:16];
    self.textField.clearButtonMode = UITextFieldViewModeWhileEditing; // hiện nút X khi nhập
    self.textField.returnKeyType = UIReturnKeyDone; // phím return
    [self.view addSubview:self.textField];
    
    UIButton *closeBtn = [[UIButton alloc]init];
    [closeBtn setTitle:self.type ==ModalTypeAdd?@"Them": @"Luu" forState:UIControlStateNormal];
    [closeBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    if(self.type ==ModalTypeAdd){
        [closeBtn addTarget:self action:@selector(addNote
                                                  ) forControlEvents:UIControlEventTouchUpInside];
    }else{
        [closeBtn addTarget:self action:@selector(updateNote
                                                  ) forControlEvents:UIControlEventTouchUpInside];
    }
    
    closeBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:closeBtn];
    
    
    //nut xoa
    UIButton *deleteBtn = [[UIButton alloc]init];
    [deleteBtn setTitle: @"Xoa" forState:UIControlStateNormal];
    [deleteBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [deleteBtn addTarget:self action:@selector(deleteNote) forControlEvents:UIControlEventTouchUpInside];
    deleteBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:deleteBtn];
    
    UIButton *closeBtnX = [UIButton buttonWithType:UIButtonTypeSystem];
    UIImage *closeImage = [UIImage systemImageNamed:@"xmark"];
    [closeBtnX setImage:closeImage forState:UIControlStateNormal];
    
    closeBtnX.translatesAutoresizingMaskIntoConstraints = NO;
    [closeBtnX addTarget:self action:@selector(closeModal) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:closeBtnX];
    
    UILabel *content = [[UILabel alloc]init];
    content.text = @"Noi dung";
    content.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:content];
    
    
    
    
    NSMutableArray *constraints =  [NSMutableArray arrayWithArray:@[
        [title.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [title.topAnchor constraintEqualToAnchor:box.topAnchor constant:30],
        
        [content.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:20],
        [content.leadingAnchor constraintEqualToAnchor:box.leadingAnchor constant:20],
        
        [self.textField.topAnchor constraintEqualToAnchor:content.bottomAnchor constant:20],
        [self.textField.leadingAnchor constraintEqualToAnchor:box.leadingAnchor constant:20],
        [self.textField.trailingAnchor constraintEqualToAnchor:box.trailingAnchor constant: -20],
        
       
        
        
        [closeBtnX.topAnchor constraintEqualToAnchor:box.topAnchor constant:20],
        [closeBtnX.trailingAnchor constraintEqualToAnchor:box.trailingAnchor constant:-20],
        
        [box.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [box.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [box.widthAnchor constraintEqualToConstant:300],
        [box.heightAnchor constraintEqualToConstant:300],
    ]];
    if(self.type == ModalTypeAdd){
    [
        constraints addObjectsFromArray:        @[
            [closeBtn.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
            [closeBtn.bottomAnchor constraintEqualToAnchor:box.bottomAnchor constant:-20],
        ]
    ];
}
    else{
        [
            constraints addObjectsFromArray:        @[
            [closeBtn.leadingAnchor constraintEqualToAnchor:box.leadingAnchor constant: 60],
                [closeBtn.bottomAnchor constraintEqualToAnchor:box.bottomAnchor constant:-20],
            [deleteBtn.trailingAnchor constraintEqualToAnchor:box.trailingAnchor constant: -60],
            [deleteBtn.bottomAnchor constraintEqualToAnchor:box.bottomAnchor constant:-20],
            ]
        ];
    }
    [NSLayoutConstraint activateConstraints:constraints];
    // Do any additional setup after loading the view.
}
-(void)closeModal{
    [self dismissViewControllerAnimated:YES completion:nil] ;
}
-(void)addNote {
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    
    NSManagedObject *note = [NSEntityDescription insertNewObjectForEntityForName:@"NoteItem"
        inManagedObjectContext:context];
    [note setValue:[NSUUID UUID] forKey:@"id"];
    [note setValue:self.textField.text forKey:@"content"];
    
    NSError *error = nil;
    if (![context save:&error]) {
        NSLog(@"Lỗi lưu: %@", error);
    }else{
        NSLog(@"luu note thanh cong");
        if ([self.delegate respondsToSelector:@selector(didAddNote)]) {
                [self.delegate didAddNote];
            }
    }
    [self dismissViewControllerAnimated:YES completion:nil] ;
}
- (void)updateNote {
    
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    
    // Tìm note theo id
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"NoteItem"];
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"id == %@", self.noteId];
    [fetchRequest setPredicate:predicate];
    
    NSError *error = nil;
    NSArray *results = [context executeFetchRequest:fetchRequest error:&error];
    
    if (results.count > 0) {
        NSManagedObject *note = results.firstObject;
        [note setValue:self.textField.text forKey:@"content"];
        
        if (![context save:&error]) {
            NSLog(@"Lỗi khi cập nhật: %@", error.localizedDescription);
        } else {
            NSLog(@"Cập nhật thành công");
            if ([self.delegate respondsToSelector:@selector(didAddNote)]) {
                [self.delegate didAddNote];
            }
        }
    } else {
        NSLog(@"Không tìm thấy note để sửa");
    }
    [self dismissViewControllerAnimated:YES completion:nil] ;
}

- (void)deleteNote{
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    
    // Tìm note theo id
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"NoteItem"];
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"id == %@", self.noteId];
    [fetchRequest setPredicate:predicate];
    
    NSError *error = nil;
    NSArray *results = [context executeFetchRequest:fetchRequest error:&error];
    
    if (results.count > 0) {
        NSManagedObject *note = results.firstObject;
        [context deleteObject:note];
        
        if (![context save:&error]) {
            NSLog(@"Lỗi khi xóa: %@", error.localizedDescription);
        } else {
            NSLog(@"Xóa thành công");
            if ([self.delegate respondsToSelector:@selector(didAddNote)]) {
                [self.delegate didAddNote];
            }
        }
    } else {
        NSLog(@"Không tìm thấy note để xóa");
    }
    [self dismissViewControllerAnimated:YES completion:nil] ;
}

/*
 #pragma mark - Navigation
 
 // In a storyboard-based application, you will often want to do a little preparation before navigation
 - (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
 // Get the new view controller using [segue destinationViewController].
 // Pass the selected object to the new view controller.
 }
 */
                                                    
@end
