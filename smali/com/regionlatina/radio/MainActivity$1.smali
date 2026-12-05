.class Lcom/regionlatina/radio/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/regionlatina/radio/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/regionlatina/radio/MainActivity;


# direct methods
.method constructor <init>(Lcom/regionlatina/radio/MainActivity;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/regionlatina/radio/MainActivity$1;->this$0:Lcom/regionlatina/radio/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/regionlatina/radio/Schedule;->describe(J)Ljava/lang/String;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lcom/regionlatina/radio/MainActivity$1;->this$0:Lcom/regionlatina/radio/MainActivity;

    iget-object v1, v1, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/regionlatina/radio/MainActivity$1;->this$0:Lcom/regionlatina/radio/MainActivity;

    iget-object v1, v1, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/regionlatina/radio/MainActivity$1;->this$0:Lcom/regionlatina/radio/MainActivity;

    iget-object v0, v0, Lcom/regionlatina/radio/MainActivity;->h:Landroid/os/Handler;

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
