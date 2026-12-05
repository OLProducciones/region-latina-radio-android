.class public final synthetic Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lcom/regionlatina/radio/RadioService;


# direct methods
.method public synthetic constructor <init>(Lcom/regionlatina/radio/RadioService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda1;->f$0:Lcom/regionlatina/radio/RadioService;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object v0, p0, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda1;->f$0:Lcom/regionlatina/radio/RadioService;

    invoke-virtual {v0, p1}, Lcom/regionlatina/radio/RadioService;->lambda$play$1$com-regionlatina-radio-RadioService(Landroid/media/MediaPlayer;)V

    return-void
.end method
