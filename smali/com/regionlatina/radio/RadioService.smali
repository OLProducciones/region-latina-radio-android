.class public Lcom/regionlatina/radio/RadioService;
.super Landroid/app/Service;
.source "RadioService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/regionlatina/radio/RadioService$Listener;
    }
.end annotation


# static fields
.field static final CH:Ljava/lang/String; = "radio"

.field static final HTTP:Ljava/lang/String; = "http://jcbroadcast.org:8000/regionlatina"

.field static final HTTPS:Ljava/lang/String; = "https://jcbroadcast.org:8000/regionlatina"

.field static listener:Lcom/regionlatina/radio/RadioService$Listener; = null

.field static state:Ljava/lang/String; = "stopped"

.field static title:Ljava/lang/String; = ""


# instance fields
.field mp:Landroid/media/MediaPlayer;

.field poller:Ljava/lang/Thread;

.field volatile polling:Z

.field triedHttp:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 22
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "^(.*?)\\.(mp3|m4a|aac|wav|flac|ogg)\\s*-\\s*(.*)$"

    const/4 v1, 0x2

    .line 23
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 24
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    goto :goto_0

    :cond_1
    const-string v0, "(?i)\\.(mp3|m4a|aac|wav|flac|ogg)$"

    const-string v1, ""

    .line 25
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 26
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static set(Ljava/lang/String;)V
    .locals 1

    .line 62
    sput-object p0, Lcom/regionlatina/radio/RadioService;->state:Ljava/lang/String;

    sget-object v0, Lcom/regionlatina/radio/RadioService;->listener:Lcom/regionlatina/radio/RadioService$Listener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/regionlatina/radio/RadioService$Listener;->onState(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method fetchTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    .line 31
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const-string v1, "Icy-MetaData"

    const-string v2, "1"

    .line 32
    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x1f40

    .line 33
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2710

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 34
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v2, "icy-metaint"

    .line 36
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const/16 v2, 0x3e80

    :goto_0
    const/16 v3, 0x1000

    :try_start_2
    new-array v4, v3, [B

    int-to-long v5, v2

    :goto_1
    const-wide/16 v7, 0x0

    const/4 v2, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_1

    int-to-long v7, v3

    .line 38
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v8, v7

    invoke-virtual {v1, v4, v2, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-gez v2, :cond_0

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :cond_0
    int-to-long v7, v2

    sub-long/2addr v5, v7

    goto :goto_1

    .line 39
    :cond_1
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v3

    mul-int/lit8 v3, v3, 0x10

    new-array v4, v3, [B

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v3, :cond_3

    sub-int v6, v3, v5

    .line 40
    invoke-virtual {v1, v4, v5, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-gez v6, :cond_2

    goto :goto_3

    :cond_2
    add-int/2addr v5, v6

    goto :goto_2

    .line 41
    :cond_3
    :goto_3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 42
    new-instance p1, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p1, v4, v2, v5, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    const-string v1, "StreamTitle=\'(.*?)\';"

    .line 43
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/regionlatina/radio/RadioService;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_4
    return-object v0
.end method

.method synthetic lambda$play$1$com-regionlatina-radio-RadioService(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 96
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    invoke-static {}, Lcom/regionlatina/radio/Keep;->ok()V

    const-string p1, "playing"

    invoke-static {p1}, Lcom/regionlatina/radio/RadioService;->set(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/regionlatina/radio/RadioService;->polling:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->startPoll()V

    :cond_0
    return-void
.end method

.method synthetic lambda$play$2$com-regionlatina-radio-RadioService(Landroid/media/MediaPlayer;II)Z
    .locals 0

    invoke-static {p0}, Lcom/regionlatina/radio/Keep;->onFail(Lcom/regionlatina/radio/RadioService;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$startPoll$0$com-regionlatina-radio-RadioService()V
    .locals 3

    .line 51
    :goto_0
    iget-boolean v0, p0, Lcom/regionlatina/radio/RadioService;->polling:Z

    if-eqz v0, :cond_3

    .line 52
    iget-boolean v0, p0, Lcom/regionlatina/radio/RadioService;->triedHttp:Z

    const-string v1, "http://jcbroadcast.org:8000/regionlatina"

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_1

    :cond_0
    const-string v0, "https://jcbroadcast.org:8000/regionlatina"

    :goto_1
    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/RadioService;->fetchTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 53
    iget-boolean v2, p0, Lcom/regionlatina/radio/RadioService;->triedHttp:Z

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/regionlatina/radio/RadioService;->fetchTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    :cond_1
    iget-boolean v1, p0, Lcom/regionlatina/radio/RadioService;->polling:Z

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    sget-object v1, Lcom/regionlatina/radio/RadioService;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    sput-object v0, Lcom/regionlatina/radio/RadioService;->title:Ljava/lang/String;

    sget-object v0, Lcom/regionlatina/radio/RadioService;->state:Ljava/lang/String;

    invoke-static {v0}, Lcom/regionlatina/radio/RadioService;->set(Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/regionlatina/radio/Speak;->tick()V

    const-wide/16 v0, 0x1f40

    .line 55
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_3
    return-void
.end method

.method notif()Landroid/app/Notification;
    .locals 6

    .line 75
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "radio"

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    .line 76
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v3, "Radio"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v3, "notification"

    .line 77
    invoke-virtual {p0, v3}, Lcom/regionlatina/radio/RadioService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    invoke-virtual {v3, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 79
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/regionlatina/radio/MainActivity;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v3, 0x0

    const/high16 v4, 0x4000000

    invoke-static {p0, v3, v0, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 80
    new-instance v3, Landroid/content/Intent;

    const-class v5, Lcom/regionlatina/radio/RadioService;

    invoke-direct {v3, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "stop"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/4 v5, 0x1

    .line 81
    invoke-static {p0, v5, v3, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 82
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v2, :cond_1

    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_0
    const-string v1, "Regi\u00f3n Latina"

    .line 83
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "Sonando en vivo"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const v2, 0x1080024

    .line 84
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    new-instance v1, Landroid/app/Notification$Action$Builder;

    const/4 v2, 0x0

    const-string v4, "Pausar"

    invoke-direct {v1, v2, v4, v3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 85
    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 0

    invoke-static {}, Lcom/regionlatina/radio/Keep;->end()V

    invoke-static {}, Lcom/regionlatina/radio/Speak;->down()V

    .line 118
    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->release()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 67
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string p2, "stop"

    .line 68
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x2

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->stopAll()V

    return p2

    :cond_1
    const/4 p1, 0x1

    .line 69
    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->notif()Landroid/app/Notification;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lcom/regionlatina/radio/RadioService;->startForeground(ILandroid/app/Notification;)V

    invoke-static {p0}, Lcom/regionlatina/radio/Keep;->begin(Lcom/regionlatina/radio/RadioService;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/regionlatina/radio/RadioService;->triedHttp:Z

    const-string p1, "http://jcbroadcast.org:8000/regionlatina"

    .line 70
    invoke-virtual {p0, p1}, Lcom/regionlatina/radio/RadioService;->play(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/regionlatina/radio/Speak;->init(Lcom/regionlatina/radio/RadioService;)V

    return p2
.end method

.method play(Ljava/lang/String;)V
    .locals 4

    .line 89
    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->release()V

    const-string v0, "loading"

    .line 90
    invoke-static {v0}, Lcom/regionlatina/radio/RadioService;->set(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 92
    :try_start_0
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    .line 93
    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 94
    iget-object v1, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0, v0}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 95
    iget-object v1, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 96
    iget-object p1, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda1;-><init>(Lcom/regionlatina/radio/RadioService;)V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 97
    iget-object p1, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda2;-><init>(Lcom/regionlatina/radio/RadioService;)V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object p1, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/regionlatina/radio/Keep$C;

    invoke-direct {v1}, Lcom/regionlatina/radio/Keep$C;-><init>()V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 102
    iget-object p1, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 104
    iget-boolean p1, p0, Lcom/regionlatina/radio/RadioService;->triedHttp:Z

    if-nez p1, :cond_0

    iput-boolean v0, p0, Lcom/regionlatina/radio/RadioService;->triedHttp:Z

    const-string p1, "http://jcbroadcast.org:8000/regionlatina"

    invoke-virtual {p0, p1}, Lcom/regionlatina/radio/RadioService;->play(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/regionlatina/radio/Keep;->onFail(Lcom/regionlatina/radio/RadioService;)V

    :goto_0
    return-void
.end method

.method release()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/regionlatina/radio/RadioService;->mp:Landroid/media/MediaPlayer;

    :cond_0
    return-void
.end method

.method startPoll()V
    .locals 2

    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lcom/regionlatina/radio/RadioService;->polling:Z

    .line 50
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/regionlatina/radio/RadioService$$ExternalSyntheticLambda0;-><init>(Lcom/regionlatina/radio/RadioService;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/regionlatina/radio/RadioService;->poller:Ljava/lang/Thread;

    .line 58
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method stopAll()V
    .locals 2

    invoke-static {}, Lcom/regionlatina/radio/Keep;->end()V

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lcom/regionlatina/radio/RadioService;->polling:Z

    iget-object v0, p0, Lcom/regionlatina/radio/RadioService;->poller:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    const-string v0, ""

    sput-object v0, Lcom/regionlatina/radio/RadioService;->title:Ljava/lang/String;

    .line 112
    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->release()V

    const-string v0, "error"

    .line 113
    sget-object v1, Lcom/regionlatina/radio/RadioService;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "stopped"

    invoke-static {v0}, Lcom/regionlatina/radio/RadioService;->set(Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x1

    .line 114
    invoke-virtual {p0, v0}, Lcom/regionlatina/radio/RadioService;->stopForeground(Z)V

    .line 115
    invoke-virtual {p0}, Lcom/regionlatina/radio/RadioService;->stopSelf()V

    return-void
.end method
