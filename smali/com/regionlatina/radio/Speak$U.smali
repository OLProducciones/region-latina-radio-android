.class final Lcom/regionlatina/radio/Speak$U;
.super Landroid/speech/tts/UtteranceProgressListener;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/lang/String;)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Lcom/regionlatina/radio/Speak;->vol(F)V

    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Lcom/regionlatina/radio/Speak;->vol(F)V

    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 1

    const/high16 v0, 0x3e800000    # 0.25f

    invoke-static {v0}, Lcom/regionlatina/radio/Speak;->vol(F)V

    return-void
.end method
