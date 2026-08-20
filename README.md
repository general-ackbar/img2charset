# img2charset
 
**img2charset** - create NES character set/rom from images
 
 
## Synopsis
 
```
img2charset -i <input> [-o <output>]
```
 
## Description
 
`img2charset` converts a spritesheet or image in bitmap format to a NES character rom. Very simple algoritm with a best effort result.
 
 
## Options
 
| Option | Description |
| --- | --- |
| `-i (name)` | Input file. Must be a valid bitmap image. |
| `-o (name)` | Output name. |
 
 
## Examples

`img2charset -i sheet_version4.png -o sprites.chr `