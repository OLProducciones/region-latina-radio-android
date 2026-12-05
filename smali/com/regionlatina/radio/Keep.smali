.class public Lcom/regionlatina/radio/Keep;
.super Ljava/lang/Object;
.source "Keep.java"


# static fields
.field static am:Landroid/media/AudioManager;

.field static focus:Lcom/regionlatina/radio/Keep$F;

.field static h:Landroid/os/Handler;

.field static played:Z

.field static retries:I

.field static svc:Lcom/regionlatina/radio/RadioService;

.field static wake:Landroid/os/PowerManager$WakeLock;

.field static want:Z

.field static wifi:Landroid/net/wifi/WifiManager$WifiLock;


# direct methods
.method static begin(Lcom/regionlatina/radio/RadioService;)V
    .locals 5

    sput-object p0, Lcom/regionlatina/radio/Keep;->svc:Lcom/regionlatina/radio/RadioService;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/regionlatina/radio/Keep;->want:Z

    const/4 v0, 0x0

    sput v0, Lcom/regionlatina/radio/Keep;->retries:I

    sput-boolean v0, Lcom/regionlatina/radio/Keep;->played:Z

    sget-object v0, Lcom/regionlatina/radio/Keep;->h:Landroid/os/Handler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/regionlatina/radio/Keep;->h:Landroid/os/Handler;

    :cond_0
    :try_start_0
    sget-object v0, Lcom/regionlatina/radio/Keep;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x3

    const-string v2, "rl:wifi"

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    sput-object v0, Lcom/regionlatina/radio/Keep;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    :cond_1
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/regionlatina/radio/Keep;->wake:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_2

    const-string v1, "power"

    invoke-virtual {p0, v1}, Lcom/regionlatina/radio/RadioService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x1

    const-string v2, "rl:wake"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    sput-object v0, Lcom/regionlatina/radio/Keep;->wake:Landroid/os/PowerManager$WakeLock;

    :cond_2
    const-wide/32 v1, 0x2932e00

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/regionlatina/radio/Keep;->am:Landroid/media/AudioManager;

    if-nez v0, :cond_3

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Lcom/regionlatina/radio/RadioService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    sput-object v0, Lcom/regionlatina/radio/Keep;->am:Landroid/media/AudioManager;

    new-instance v1, Lcom/regionlatina/radio/Keep$F;

    invoke-direct {v1}, Lcom/regionlatina/radio/Keep$F;-><init>()V

    sput-object v1, Lcom/regionlatina/radio/Keep;->focus:Lcom/regionlatina/radio/Keep$F;

    :cond_3
    sget-object v1, Lcom/regionlatina/radio/Keep;->focus:Lcom/regionlatina/radio/Keep$F;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method

.method static end()V
    .locals 3

    invoke-static {}, Lcom/regionlatina/radio/Speak;->reset()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/regionlatina/radio/Keep;->want:Z

    sget-object v1, Lcom/regionlatina/radio/Keep;->h:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    :try_start_0
    sget-object v1, Lcom/regionlatina/radio/Keep;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    :cond_1
    sget-object v1, Lcom/regionlatina/radio/Keep;->wake:Landroid/os/PowerManager$WakeLock;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_2
    sget-object v1, Lcom/regionlatina/radio/Keep;->am:Landroid/media/AudioManager;

    if-eqz v1, :cond_3

    sget-object v2, Lcom/regionlatina/radio/Keep;->focus:Lcom/regionlatina/radio/Keep$F;

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method static ok()V
    .locals 2

    const/4 v0, 0x0

    sput v0, Lcom/regionlatina/radio/Keep;->retries:I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/regionlatina/radio/Keep;->played:Z

    return-void
.end method

.method static onFail(Lcom/regionlatina/radio/RadioService;)V
    .locals 5

    sget-boolean v0, Lcom/regionlatina/radio/Keep;->want:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/regionlatina/radio/RadioService;->triedHttp:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/regionlatina/radio/RadioService;->triedHttp:Z

    const-string v0, "http://jcbroadcast.org:8000/regionlatina"

    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/RadioService;->play(Ljava/lang/String;)V

    return-void

    :cond_0
    sget v0, Lcom/regionlatina/radio/Keep;->retries:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/regionlatina/radio/Keep;->retries:I

    sget-boolean v1, Lcom/regionlatina/radio/Keep;->played:Z

    if-nez v1, :cond_1

    const/4 v2, 0x3

    if-le v0, v2, :cond_2

    goto :goto_0

    :cond_1
    const/16 v2, 0x3c

    if-le v0, v2, :cond_2

    :goto_0
    const-string v0, "error"

    invoke-static {v0}, Lcom/regionlatina/radio/RadioService;->set(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->stopAll()V

    return-void

    :cond_2
    const-string v1, "loading"

    invoke-static {v1}, Lcom/regionlatina/radio/RadioService;->set(Ljava/lang/String;)V

    sget-object v1, Lcom/regionlatina/radio/Keep;->h:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    new-instance v2, Lcom/regionlatina/radio/Keep$R;

    invoke-direct {v2, p0}, Lcom/regionlatina/radio/Keep$R;-><init>(Lcom/regionlatina/radio/RadioService;)V

    const-wide/16 v3, 0xbb8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method
