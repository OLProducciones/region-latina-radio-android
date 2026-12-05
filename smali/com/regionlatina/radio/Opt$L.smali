.class final Lcom/regionlatina/radio/Opt$L;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field private final p:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/regionlatina/radio/Opt$L;->p:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    xor-int/lit8 v0, p2, 0x1

    sput-boolean v0, Lcom/regionlatina/radio/Speak;->off:Z

    iget-object v0, p0, Lcom/regionlatina/radio/Opt$L;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tts"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p2, :cond_0

    invoke-static {}, Lcom/regionlatina/radio/Speak;->rearm()V

    return-void

    :cond_0
    invoke-static {}, Lcom/regionlatina/radio/Speak;->stop()V

    return-void
.end method
