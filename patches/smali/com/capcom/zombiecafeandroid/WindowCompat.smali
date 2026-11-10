.class public final Lcom/capcom/zombiecafeandroid/WindowCompat;
.super Ljava/lang/Object;

# ZCR: window compatibility - keep the screen on while the cafe runs and
# render into the display-cutout (notch) area. MUST be called on the UI
# thread (Activity.onCreate): setAttributes() touches the view hierarchy
# and throws CalledFromWrongThreadException from the GL thread.
# (2026-11-03: the first attempt did this from JNI on the GLThread and
# only addFlags worked.)

.method public static apply(Landroid/view/Window;)V
    .locals 3

    if-eqz p0, :end

    # FLAG_KEEP_SCREEN_ON = 0x80
    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V


    # immersive flags need KitKat+ (safe no-op below that)
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :after_immersive

    # immersive edge-to-edge: fill the display-cutout strip (the left gap)
    # and go behind the nav bar. LAYOUT_STABLE|LAYOUT_HIDE_NAVIGATION|
    # LAYOUT_FULLSCREEN|HIDE_NAVIGATION|FULLSCREEN|IMMERSIVE_STICKY = 0x1706
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 v0, -0x1

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Landroid/view/Window;->setLayout(II)V



    :after_immersive
    # LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES = 1, API 27+
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :end

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :end
    return-void
.end method


.method public static realWidth(Landroid/view/Display;)I
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :fallback

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v0, v0, Landroid/graphics/Point;->x:I

    return v0

    :fallback
    invoke-virtual {p0}, Landroid/view/Display;->getWidth()I

    move-result v0

    return v0
.end method

.method public static realHeight(Landroid/view/Display;)I
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :fallback

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v0, v0, Landroid/graphics/Point;->y:I

    return v0

    :fallback
    invoke-virtual {p0}, Landroid/view/Display;->getHeight()I

    move-result v0

    return v0
.end method

