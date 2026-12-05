.class public Lcom/regionlatina/radio/Speak;
.super Ljava/lang/Object;
.source "Speak.java"


# static fields
.field static lastP:Ljava/lang/String;

.field static lastT:Ljava/lang/String;

.field static off:Z

.field static ready:Z

.field static tts:Landroid/speech/tts/TextToSpeech;


# direct methods
.method static down()V
    .locals 2

    :try_start_0
    sget-object v0, Lcom/regionlatina/radio/Speak;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    sput-object v0, Lcom/regionlatina/radio/Speak;->tts:Landroid/speech/tts/TextToSpeech;

    sput-boolean v0, Lcom/regionlatina/radio/Speak;->ready:Z

    :cond_0
    return-void
.end method

.method static init(Lcom/regionlatina/radio/RadioService;)V
    .locals 4

    :try_start_0
    const-string v0, "rl"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/regionlatina/radio/RadioService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "tts"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    sput-boolean v1, Lcom/regionlatina/radio/Speak;->off:Z

    sget-object v0, Lcom/regionlatina/radio/Speak;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_0

    new-instance v0, Landroid/speech/tts/TextToSpeech;

    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/regionlatina/radio/Speak$I;

    invoke-direct {v2}, Lcom/regionlatina/radio/Speak$I;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    sput-object v0, Lcom/regionlatina/radio/Speak;->tts:Landroid/speech/tts/TextToSpeech;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method static rearm()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/regionlatina/radio/Speak;->lastT:Ljava/lang/String;

    sput-object v0, Lcom/regionlatina/radio/Speak;->lastP:Ljava/lang/String;

    return-void
.end method

.method static reset()V
    .locals 0

    invoke-static {}, Lcom/regionlatina/radio/Speak;->rearm()V

    invoke-static {}, Lcom/regionlatina/radio/Speak;->stop()V

    return-void
.end method

.method static say(Ljava/lang/String;)V
    .locals 4

    :try_start_0
    sget-object v0, Lcom/regionlatina/radio/Speak;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "rl"

    invoke-virtual {v0, p0, v1, v2, v3}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method static stop()V
    .locals 1

    :try_start_0
    sget-object v0, Lcom/regionlatina/radio/Speak;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Lcom/regionlatina/radio/Speak;->vol(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method static tick()V
    .locals 4

    :try_start_0
    sget-boolean v0, Lcom/regionlatina/radio/Speak;->off:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/regionlatina/radio/Speak;->ready:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/regionlatina/radio/RadioService;->state:Ljava/lang/String;

    const-string v1, "playing"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/regionlatina/radio/Schedule;->describe(J)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/regionlatina/radio/Speak;->lastP:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sput-object v0, Lcom/regionlatina/radio/Speak;->lastP:Ljava/lang/String;

    invoke-static {v0}, Lcom/regionlatina/radio/Speak;->say(Ljava/lang/String;)V

    :cond_0
    sget-object v0, Lcom/regionlatina/radio/RadioService;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/regionlatina/radio/Speak;->lastT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sput-object v0, Lcom/regionlatina/radio/Speak;->lastT:Ljava/lang/String;

    const-string v1, "Ahora suena: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/regionlatina/radio/Speak;->say(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method static vol(F)V
    .locals 1

    :try_start_0
    sget-object v0, Lcom/regionlatina/radio/Keep;->svc:Lcom/regionlatina/radio/RadioService;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p0}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
