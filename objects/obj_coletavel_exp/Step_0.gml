// Aumentando

image_xscale += 0.1
image_yscale = image_xscale


// Deixando transparente

image_alpha = lerp(image_alpha, 0, 0.2)

// Movendo

hspeed = -1;
vspeed = -2;

// Destruindo
if image_alpha <= 0.1 instance_destroy()