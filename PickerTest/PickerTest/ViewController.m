//
//  ViewController.m
//  PickerTest
//
//  Created by BCL Device 8 on 22/8/23.
//

#import "ViewController.h"
#import "DLCPGradientColorPickerController.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
}

- (IBAction)buttonPressed:(UIButton *)sender {
    DLCPGradientColorPickerController *controllr = [[DLCPGradientColorPickerController alloc] init];
    [self presentViewController:controllr animated:YES completion:nil];
}


@end
