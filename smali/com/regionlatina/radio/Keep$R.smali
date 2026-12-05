.class final Lcom/regionlatina/radio/Keep$R;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final s:Lcom/regionlatina/radio/RadioService;


# direct methods
.method constructor <init>(Lcom/regionlatina/radio/RadioService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/regionlatina/radio/Keep$R;->s:Lcom/regionlatina/radio/RadioService;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    sget-boolean v0, Lcom/regionlatina/radio/Keep;->want:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/regionlatina/radio/Keep;->retries:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    const-string v1, "https://jcbroadcast.org:8000/regionlatina"

    goto :goto_0

    :cond_0
    const-string v1, "http://jcbroadcast.org:8000/regionlatina"

    :goto_0
    iget-object v0, p0, Lcom/regionlatina/radio/Keep$R;->s:Lcom/regionlatina/radio/RadioService;

    invoke-virtual {v0, v1}, Lcom/regionlatina/radio/RadioService;->play(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
