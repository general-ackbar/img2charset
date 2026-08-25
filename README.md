# img2charset
 
**img2charset** - create NES character set/rom from images
 
 
## Synopsis
 
```
img2charset -i <input> [-o <output>]
```
 
## Description
 
`img2charset` converts a spritesheet or image in bitmap format to a NES character rom. Very simple algoritm with a best effort result.
 
 The utility contain very few guards and assume that the input is correct. E.g. for a spritesheet the sprites should be arranged i 8x8 tiles.
## Options
 
| Option | Description |
| --- | --- |
| `-i (name)` | Input file. Must be a valid bitmap image. |
| `-o (name)` | Output name. |
 
 
## Examples

`img2charset -i sheet_version4.png -o sprites.chr `

## A note on AI. 
This program is created without the use of AI, however the README.md is written by AI