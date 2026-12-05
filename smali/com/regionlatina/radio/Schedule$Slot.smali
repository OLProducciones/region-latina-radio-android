.class Lcom/regionlatina/radio/Schedule$Slot;
.super Ljava/lang/Object;
.source "Schedule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/regionlatina/radio/Schedule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Slot"
.end annotation


# instance fields
.field final days:[I

.field final end:I

.field final name:Ljava/lang/String;

.field final source:Ljava/lang/String;

.field final start:I


# direct methods
.method constructor <init>([IIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/regionlatina/radio/Schedule$Slot;->days:[I

    mul-int/lit8 p2, p2, 0x3c

    iput p2, p0, Lcom/regionlatina/radio/Schedule$Slot;->start:I

    mul-int/lit8 p3, p3, 0x3c

    iput p3, p0, Lcom/regionlatina/radio/Schedule$Slot;->end:I

    iput-object p4, p0, Lcom/regionlatina/radio/Schedule$Slot;->name:Ljava/lang/String;

    iput-object p5, p0, Lcom/regionlatina/radio/Schedule$Slot;->source:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method on(I)Z
    .locals 5

    .line 16
    iget-object v0, p0, Lcom/regionlatina/radio/Schedule$Slot;->days:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method
