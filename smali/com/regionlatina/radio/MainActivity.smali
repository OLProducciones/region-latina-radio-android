.class public Lcom/regionlatina/radio/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field btn:Landroid/widget/Button;

.field h:Landroid/os/Handler;

.field prog:Landroid/widget/TextView;

.field song:Landroid/widget/TextView;

.field status:Landroid/widget/TextView;

.field tick:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 14
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/regionlatina/radio/MainActivity;->h:Landroid/os/Handler;

    .line 77
    new-instance v0, Lcom/regionlatina/radio/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/regionlatina/radio/MainActivity$1;-><init>(Lcom/regionlatina/radio/MainActivity;)V

    iput-object v0, p0, Lcom/regionlatina/radio/MainActivity;->tick:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-regionlatina-radio-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/regionlatina/radio/MainActivity;->toggle()V

    return-void
.end method

.method synthetic lambda$onResume$1$com-regionlatina-radio-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-virtual {p0, p1}, Lcom/regionlatina/radio/MainActivity;->render(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$2$com-regionlatina-radio-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 74
    new-instance v0, Lcom/regionlatina/radio/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/regionlatina/radio/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/regionlatina/radio/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .line 17
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "#0B1930"

    .line 18
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    const-string v0, "#FFC72C"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    .line 19
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 20
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 21
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 22
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v3, 0x20

    const/16 v4, 0x30

    .line 23
    invoke-virtual {v1, v3, v4, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 24
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v4, 0x7f010001

    .line 25
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 26
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const-string v4, "Logo de Regi\u00f3n Latina, la variaci\u00f3n es el sabor"

    .line 27
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 28
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    const/4 v7, 0x0

    invoke-direct {v4, v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const-string v4, "#3EE0CF"

    .line 30
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 31
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const/16 v5, 0x18

    invoke-virtual {v3, v7, v5, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 32
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 33
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    .line 35
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    const/16 v8, 0x10

    invoke-virtual {v3, v7, v7, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 36
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 37
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->prog:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    .line 39
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 40
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    invoke-virtual {v3, v7, v7, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 41
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 42
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    const/high16 v4, 0x41d00000    # 26.0f

    .line 44
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 45
    iget-object v3, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {v3, p1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {p1, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 46
    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    new-instance v0, Lcom/regionlatina/radio/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/regionlatina/radio/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/regionlatina/radio/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xdc

    invoke-direct {v0, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    invoke-virtual {p0, v1}, Lcom/regionlatina/radio/MainActivity;->setContentView(Landroid/view/View;)V

    invoke-static {p0, v1}, Lcom/regionlatina/radio/Welcome;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v1}, Lcom/regionlatina/radio/Mot;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v1}, Lcom/regionlatina/radio/Wa;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v1}, Lcom/regionlatina/radio/Opt;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v1}, Lcom/regionlatina/radio/Credits;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 49
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_0

    new-array p1, v2, [Ljava/lang/String;

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    aput-object v0, p1, v7

    invoke-virtual {p0, p1, v2}, Lcom/regionlatina/radio/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 84
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x0

    sput-object v0, Lcom/regionlatina/radio/RadioService;->listener:Lcom/regionlatina/radio/RadioService$Listener;

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 73
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 74
    new-instance v0, Lcom/regionlatina/radio/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/regionlatina/radio/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/regionlatina/radio/MainActivity;)V

    sput-object v0, Lcom/regionlatina/radio/RadioService;->listener:Lcom/regionlatina/radio/RadioService$Listener;

    .line 75
    sget-object v0, Lcom/regionlatina/radio/RadioService;->state:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/MainActivity;->render(Ljava/lang/String;)V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 82
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    iget-object v0, p0, Lcom/regionlatina/radio/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 83
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    iget-object v0, p0, Lcom/regionlatina/radio/MainActivity;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/regionlatina/radio/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method render(Ljava/lang/String;)V
    .locals 4

    .line 60
    sget-object v0, Lcom/regionlatina/radio/RadioService;->title:Ljava/lang/String;

    const-string v1, "playing"

    .line 61
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ahora suena: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 62
    :goto_0
    iget-object v2, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    :cond_1
    iget-object v2, p0, Lcom/regionlatina/radio/MainActivity;->song:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    const/16 v0, 0x8

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 64
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_2
    const/4 v3, -0x1

    goto :goto_3

    :sswitch_0
    const-string v0, "loading"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v3, 0x2

    goto :goto_3

    :sswitch_1
    const-string v0, "error"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v3, 0x1

    goto :goto_3

    :sswitch_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    :goto_3
    const-string p1, "Reproducir la radio en vivo"

    const-string v0, "Reproducir"

    const-string v1, "Pausar la radio"

    const-string v2, "Pausar"

    packed-switch v3, :pswitch_data_0

    .line 68
    iget-object v1, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const-string v2, "Regi\u00f3n Latina. La variaci\u00f3n es el sabor."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 65
    :pswitch_0
    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const-string v0, "Conectando\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 67
    :pswitch_1
    iget-object v1, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const-string v2, "No se pudo conectar. Revisa tu internet e intenta otra vez."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 66
    :pswitch_2
    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->status:Landroid/widget/TextView;

    const-string v0, "Sonando en vivo"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/regionlatina/radio/MainActivity;->btn:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    :goto_4
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1d6b2fd2 -> :sswitch_2
        0x5c4d208 -> :sswitch_1
        0x1410e13c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method toggle()V
    .locals 3

    .line 53
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/regionlatina/radio/RadioService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "stopped"

    .line 54
    sget-object v2, Lcom/regionlatina/radio/RadioService;->state:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "error"

    sget-object v2, Lcom/regionlatina/radio/RadioService;->state:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "stop"

    .line 56
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 55
    :cond_1
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_2

    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_1
    return-void
.end method
