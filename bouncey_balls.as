// Tic Tac Toe board - bouncing balls

 // Screen ports
 ldi r11 clear_screen_buffer
 ldi r12 pixel_x
 ldi r13 pixel_y
 ldi r14 draw_pixel
 ldi r15 buffer_screen
 ldi r10 clear_pixel

 // Clear buffer
 str r11 r0


 // Draw 4 vertical lines
 // X = 0, 10, 21, 31

 ldi r1 0

 .vertical_setup
     ldi r2 0
     ldi r3 32

 .vertical_loop
     str r12 r1
     str r13 r2
     str r14 r0

     inc r2
     dec r3
     brh ne .vertical_loop

     // Choose next X
     cmp r1 r0
     brh eq .vertical10

     ldi r5 10
     cmp r1 r5
     brh eq .vertical21

     ldi r5 21
     cmp r1 r5
     brh eq .vertical31

     jmp .horizontal_start

 .vertical10
     ldi r1 10
     jmp .vertical_setup

 .vertical21
     ldi r1 21
     jmp .vertical_setup

 .vertical31
     ldi r1 31
     jmp .vertical_setup


 // Draw 4 horizontal lines
 // Y = 0, 10, 21, 31
 .horizontal_start
     ldi r2 0

 .horizontal_setup
     ldi r1 0
     ldi r3 32

 .horizontal_loop
     str r12 r1
     str r13 r2
     str r14 r0

     inc r1
     dec r3
     brh ne .horizontal_loop

     // Choose next Y
     cmp r2 r0
     brh eq .horizontal10

     ldi r5 10
     cmp r2 r5
     brh eq .horizontal21

     ldi r5 21
     cmp r2 r5
     brh eq .horizontal31

     jmp .initialize_ball

 .horizontal10
     ldi r2 10
     jmp .horizontal_setup

 .horizontal21
     ldi r2 21
     jmp .horizontal_setup

 .horizontal31
     ldi r2 31
     jmp .horizontal_setup


 
 // Initialize
 .initialize_ball
     ldi r8 0      // top left ball in memory address

     ldi r1 4      // X position
     ldi r2 23     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3
     
     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // Top-left ball boundaries
     ldi r5 1       // min X
     str r8 r5 4

     ldi r5 9       // max X
     str r8 r5 5

     ldi r5 22      // min Y
     str r8 r5 6

     ldi r5 30      // max Y coord
     str r8 r5 7 
        
     ldi r8 8      // top center ball
     ldi r1 15     // X position
     ldi r2 26     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3

     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // Top-center ball boundaries
     ldi r5 11      // min X coord
     str r8 r5 4

     ldi r5 20      // max X coord
     str r8 r5 5

     ldi r5 22      // min y coord 
     str r8 r5 6

     ldi r5 30      // max y coord
     str r8 r5 7 

     ldi r8 16       // top right ball
     ldi r1 26      // X position
     ldi r2 26     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3

     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // Top-Right ball boundaries
     ldi r5 22      // min X coord
     str r8 r5 4

     ldi r5 30      // max X coord
     str r8 r5 5

     ldi r5 22      // min y coord 
     str r8 r5 6

     ldi r5 30      // max y coord
     str r8 r5 7 
     

     ldi r8 24     // middle left ball
     ldi r1 5      // X position
     ldi r2 14     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3

     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // Middle-Left ball boundaries
     ldi r5 1      // min X coord
     str r8 r5 4

     ldi r5 9      // max X coord
     str r8 r5 5

     ldi r5 11      // min y coord 
     str r8 r5 6

     ldi r5 20      // max y coord
     str r8 r5 7 



     ldi r8 32      // middle center ball
     ldi r1 11      // X position
     ldi r2 15     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3

     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // Middle-center ball boundaries
     ldi r5 11      // min X coord
     str r8 r5 4

     ldi r5 20      // max X coord
     str r8 r5 5

     ldi r5 11      // min y coord 
     str r8 r5 6

     ldi r5 20      // max y coord
     str r8 r5 7
     


     ldi r8 40      // middle right ball
     ldi r1 26      // X position
     ldi r2 15     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3

     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // Middle-right ball boundaries
     ldi r5 22      // min X coord
     str r8 r5 4

     ldi r5 30      // max X coord
     str r8 r5 5

     ldi r5 11      // min y coord 
     str r8 r5 6

     ldi r5 20      // max y coord
     str r8 r5 7

     ldi r8 48     // bottom left ball
     ldi r1 3      // X position
     ldi r2 5      // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3
     
     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // bottom-left ball boundaries
     ldi r5 1      // min X coord
     str r8 r5 4

     ldi r5 9      // max X coord
     str r8 r5 5

     ldi r5 1     // min y coord 
     str r8 r5 6

     ldi r5 9      // max y coord
     str r8 r5 7

     ldi r8 56      // bottom center ball
     ldi r1 15      // X position
     ldi r2 5     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3

     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // bottom-center ball boundaries
     ldi r5 11      // min X coord
     str r8 r5 4

     ldi r5 20      // max X coord
     str r8 r5 5

     ldi r5 1     // min y coord 
     str r8 r5 6

     ldi r5 9      // max y coord
     str r8 r5 7


     ldi r8 64      // bottom right ball
     ldi r1 26      // X position
     ldi r2 7     // Y position
     ldi r3 1      // X velocity
     ldi r4 1      // Y velocity

     str r8 r1 0
     str r8 r2 1 
     str r8 r3 2
     str r8 r4 3

     // Offsets 4 = minX, 5 = maxX, 6 = minY, 7 = maxY
     // bottom-right ball boundaries
     ldi r5 22      // min X coord
     str r8 r5 4

     ldi r5 30      // max X coord
     str r8 r5 5

     ldi r5 1     // min y coord 
     str r8 r5 6

     ldi r5 9      // max y coord
     str r8 r5 7


 // Animation loop
 .loop 
    ldi r8 0      // Start at ball 1
    ldi r9 9      // Nine balls to update
    
    .ball_loop
        // Load ball from memory
        lod r8 r1 0
        lod r8 r2 1
        lod r8 r3 2
        lod r8 r4 3
        // Erase old ball
        str r12 r1
        str r13 r2
        str r10 r0

        // Move ball
        add r1 r3 r1
        add r2 r4 r2

        // Right boundary
        lod r8 r5 5
        cmp r1 r5
        brh eq .reverse_x

        // Left boundary
        lod r8 r5 4
        cmp r1 r5
        brh eq .reverse_x

        jmp .check_y

.reverse_x
    sub r0 r3 r3

.check_y
    // Top boundary
    lod r8 r5 7
    cmp r2 r5
    brh eq .reverse_y

    // Bottom boundary
    lod r8 r5 6
    cmp r2 r5
    brh eq .reverse_y

    jmp .draw_ball

.reverse_y
 sub r0 r4 r4
 
// Draw new ball
.draw_ball
    // Draw new ball
    str r12 r1
    str r13 r2
    str r14 r0

    // Save updated position and velocity
    str r8 r1 0
    str r8 r2 1
    str r8 r3 2
    str r8 r4 3

    // Move to next ball in memory
    adi r8 8

    // Decrease number of balls remaining
    dec r9
    brh ne .ball_loop

    // Update display after all nine balls
    str r15 r0

    jmp .loop