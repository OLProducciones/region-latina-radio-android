.class final Lcom/regionlatina/radio/Keep$C;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    sget-object v0, Lcom/regionlatina/radio/Keep;->svc:Lcom/regionlatina/radio/RadioService;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/regionlatina/radio/Keep;->onFail(Lcom/regionlatina/radio/RadioService;)V

    :cond_0
    return-void
.end method
