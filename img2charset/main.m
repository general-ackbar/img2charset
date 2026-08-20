//
//  main.m
//  img2charset
//
//  Created by Jonatan Yde on 02/07/2025.
//

#import <Foundation/Foundation.h>
#import <AppKit/AppKit.h>


float GetDistanceBetweenColor(NSColor* a, NSColor* b);
NSUInteger MatchColor(NSColor* input, NSArray<NSColor*>* palette);
NSData* importTilesFromImage(NSString *file);

int main(int argc, char *argv[]) {
    @autoreleasepool {
        
        bool inverse;
        NSString *inputPath;
        NSString *outputPath;
        int opt;
        opterr = 0;
        //Input, output,inverse
        while ((opt = getopt (argc, argv, "i:o:x")) != -1)
        switch (opt)
        {
            case 'i':
                inputPath = [NSString stringWithFormat:@"%s", optarg];
                if(!outputPath)
                    outputPath = [[inputPath stringByDeletingPathExtension] stringByAppendingPathExtension:@"bin"];
                break;
            case 'o':
                outputPath = [NSString stringWithFormat:@"%s", optarg];
                break;
            case 'x':
                inverse = true;
                break;
            case '?':
                if (optopt == 'i' )
                    fprintf (stderr, "Option -%c requires an argument.\n", optopt);
                else if (isprint (optopt))
                    fprintf (stderr, "Unknown option `-%c'.\n", optopt);
                else
                    fprintf (stderr,
                             "Unknown option character `\\x%x'.\n",
                             optopt);
                return 1;
            default:
                abort ();
        }
        
        if(!inputPath)
        {
            printf("Input needed\n");
            printf("Usage: img2charset -i <input> [-o <output>]\n");
            return 1;
        }
        
        NSData *charset = importTilesFromImage(inputPath);
        NSError *err;

        [charset writeToFile: outputPath options:NSDataWritingAtomic error:&err];
        
        if(err)
            printf("An error occured [%s]", [err.description cStringUsingEncoding:NSUTF8StringEncoding] );
        else
            printf("Charset written to %s\n", [outputPath cStringUsingEncoding:NSUTF8StringEncoding]);

    }
    return 0;
}


NSData* importTilesFromImage(NSString *file)
{

    uint8_t charset[2048];
    for(int i = 0; i < 2048; i++)
        charset[i] = 0x00;
    
    NSData *inputData = [NSData dataWithContentsOfFile:file];
    NSImage *inputImage = [[NSImage alloc] initWithData:inputData];
    NSBitmapImageRep *inputRep =  [NSBitmapImageRep imageRepWithData:[inputImage TIFFRepresentation]];
    NSArray<NSColor*>*palette = @[[NSColor colorWithCalibratedRed:1 green:1 blue:1 alpha:1], [NSColor colorWithCalibratedRed:0 green:0 blue:0 alpha:1]];

    if(inputRep.size.width > 128)
    {
        printf("Input width larger than 128px\n");
        return 0;
    }
    
    if((int)inputRep.size.width % 8 != 0)
    {
        printf("Input width must be divisible with 8\n");
        //        return;
    }
    
    int byte_index = 0;
    
    for(int row = 0; row < inputRep.pixelsHigh; row+=8)
    {
        for(int column = 0; column < inputRep.pixelsWide; column+=8)
        {
            for(int y = 0; y < 8; y++)
            {
                uint8_t byte = 0;
                for(int x = 0; x< 8; x++)
                {
                    NSColor *color = [inputRep colorAtX:column+x y: row+y];
                    long color_index  = MatchColor(color, palette);
                    byte |= color_index << (7-x);
                }
                charset[byte_index++] = byte;
            }
        }
    }
    printf("Import complete\n");
    return [NSData dataWithBytes:&charset length:2048];
}


NSUInteger MatchColor(NSColor* input, NSArray<NSColor*>* palette)
     {
         NSColor *output =  nil;
         float delta = 255*255 + 255*255 + 255*255;
         
         for (NSColor *color in palette) {
             
             float dist = GetDistanceBetweenColor(color, input);
             if (dist <= delta)
             {
                 delta = dist;
                 output = color;
             }
         }
         return [palette indexOfObject: output];
     }

float GetDistanceBetweenColor(NSColor* a, NSColor* b) {
         float d =   pow((b.redComponent *255.0 - a.redComponent *255.0), 2)*0.30
                     + pow((b.greenComponent *255.0 - a.greenComponent *255.0), 2)*0.59
                     + pow((b.blueComponent *255.0 - a.blueComponent *255.0), 2)*0.11;
         
         return d;
         
}
