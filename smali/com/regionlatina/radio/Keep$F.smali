.class final Lcom/regionlatina/radio/Keep$F;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .locals 3

    sget-object v0, Lcom/regionlatina/radio/Keep;->svc:Lcom/regionlatina/radio/RadioService;

    if-eqz v0, :cond_3

    :try_start_0
    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    invoke-virtual {v0}, Lcom/regionlatina/radio/RadioService;->stopAll()V

    return-void

    :cond_0
    iget-object v1, v0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_3

    const/4 v2, -0x2

    if-ne p1, v2, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    return-void

    :cond_1
    const/4 v2, -0x3

    if-ne p1, v2, :cond_2

    const v2, 0x3e4ccccd    # 0.2f

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    return-void

    :cond_2
    const/4 v2, 0x1

    if-ne p1, v2, :cond_3

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method
