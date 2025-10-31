# Setup
1. Launch Mars and open "main.asm".
2. In the toolbar, select "Tools" and then "Bitmap Display"
3. Set "Unit Width In Pixels" and "Unit Height In Pixels" to 2
4. Set "Display Width In Pixels" and "Display Height In Pixels" to 256
5. Set "Base address for display" to "0x10010000 (static data)"
6. Click "Connect to MIPS"

# Running
1. Assemble and run "main.asm"
2. When prompted to select a card, input an integer in the range [0, 15] and click "OK"
3. Try match cards with the same value by flipping them consecutively
4. The game ends when all card pairs have been matched


<video src="assets/video.mp4" width="640" height="480" controls></video>