.class public final synthetic Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/regionlatina/radio/RadioService;


# direct methods
.method public synthetic constructor <init>(Lcom/regionlatina/radio/RadioService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda2;->f$0:Lcom/regionlatina/radio/RadioService;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    iget-object v0, p0, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda2;->f$0:Lcom/regionlatina/radio/RadioService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/regionlatina/radio/RadioService;->lambda$play$2$com-regionlatina-radio-RadioService(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
