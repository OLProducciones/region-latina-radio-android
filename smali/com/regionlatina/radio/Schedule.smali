.class public Lcom/regionlatina/radio/Schedule;
.super Ljava/lang/Object;
.source "Schedule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/regionlatina/radio/Schedule$Slot;
    }
.end annotation


# static fields
.field static final COMMON:[Lcom/regionlatina/radio/Schedule$Slot;

.field static final DAYS:[Ljava/lang/String;

.field static final DO:[I

.field static final LJ:[I

.field static final LV:[I

.field static final MM:[I

.field static final NORMAL:[Lcom/regionlatina/radio/Schedule$Slot;

.field static final SA:[I

.field static final VI:[I

.field static final XMAS:[Lcom/regionlatina/radio/Schedule$Slot;

.field public static final XMAS_END_D:I = 0x7

.field public static final XMAS_END_M:I = 0x1

.field public static final XMAS_END_Y:I = 0x7eb


# direct methods
.method static constructor <clinit>()V
    .locals 20

    const/4 v0, 0x7

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "domingo"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "lunes"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "martes"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "mi\u00e9rcoles"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "jueves"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "viernes"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "s\u00e1bado"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    .line 11
    sput-object v1, Lcom/regionlatina/radio/Schedule;->DAYS:[Ljava/lang/String;

    .line 18
    filled-new-array {v5, v6, v7, v8}, [I

    move-result-object v11

    sput-object v11, Lcom/regionlatina/radio/Schedule;->LJ:[I

    filled-new-array {v5, v6, v7, v8, v9}, [I

    move-result-object v1

    sput-object v1, Lcom/regionlatina/radio/Schedule;->LV:[I

    filled-new-array {v6, v7}, [I

    move-result-object v13

    sput-object v13, Lcom/regionlatina/radio/Schedule;->MM:[I

    filled-new-array {v9}, [I

    move-result-object v2

    sput-object v2, Lcom/regionlatina/radio/Schedule;->VI:[I

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/regionlatina/radio/Schedule;->SA:[I

    filled-new-array {v4}, [I

    move-result-object v9

    sput-object v9, Lcom/regionlatina/radio/Schedule;->DO:[I

    new-array v8, v8, [Lcom/regionlatina/radio/Schedule$Slot;

    .line 20
    new-instance v10, Lcom/regionlatina/radio/Schedule$Slot;

    const/16 v14, 0x16

    const/16 v15, 0x18

    const-string v16, "Melod\u00edas para el Alma"

    const-string v17, "Dynamix FM"

    move-object v12, v10

    invoke-direct/range {v12 .. v17}, Lcom/regionlatina/radio/Schedule$Slot;-><init>([IIILjava/lang/String;Ljava/lang/String;)V

    aput-object v10, v8, v3

    new-instance v10, Lcom/regionlatina/radio/Schedule$Slot;

    const/16 v16, 0x12

    const/16 v17, 0x13

    const-string v18, "Tu Espacio Infantil"

    const-string v19, "Dynamix FM"

    move-object v14, v10

    move-object v15, v2

    invoke-direct/range {v14 .. v19}, Lcom/regionlatina/radio/Schedule$Slot;-><init>([IIILjava/lang/String;Ljava/lang/String;)V

    aput-object v10, v8, v4

    new-instance v2, Lcom/regionlatina/radio/Schedule$Slot;

    const/16 v16, 0x16

    const/16 v17, 0x18

    const-string v18, "El Parrandero"

    const-string v19, "Dynamix FM"

    move-object v14, v2

    move-object v15, v0

    invoke-direct/range {v14 .. v19}, Lcom/regionlatina/radio/Schedule$Slot;-><init>([IIILjava/lang/String;Ljava/lang/String;)V

    aput-object v2, v8, v5

    new-instance v0, Lcom/regionlatina/radio/Schedule$Slot;

    const/16 v16, 0xf

    const/16 v17, 0x10

    const-string v18, "Tejano Vive"

    const-string v19, "ASHX"

    move-object v14, v0

    move-object v15, v9

    invoke-direct/range {v14 .. v19}, Lcom/regionlatina/radio/Schedule$Slot;-><init>([IIILjava/lang/String;Ljava/lang/String;)V

    aput-object v0, v8, v6

    new-instance v0, Lcom/regionlatina/radio/Schedule$Slot;

    const/16 v16, 0x10

    const/16 v17, 0x12

    const-string v18, "La Hora Duranguense"

    const-string v19, "ASHX"

    move-object v14, v0

    invoke-direct/range {v14 .. v19}, Lcom/regionlatina/radio/Schedule$Slot;-><init>([IIILjava/lang/String;Ljava/lang/String;)V

    aput-object v0, v8, v7

    sput-object v8, Lcom/regionlatina/radio/Schedule;->COMMON:[Lcom/regionlatina/radio/Schedule$Slot;

    new-array v0, v4, [Lcom/regionlatina/radio/Schedule$Slot;

    .line 27
    new-instance v2, Lcom/regionlatina/radio/Schedule$Slot;

    const/16 v12, 0x14

    const/16 v13, 0x16

    const-string v14, "Recuerdos del Ayer"

    const-string v15, "Radio At\u00f3mica"

    move-object v10, v2

    invoke-direct/range {v10 .. v15}, Lcom/regionlatina/radio/Schedule$Slot;-><init>([IIILjava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v3

    sput-object v0, Lcom/regionlatina/radio/Schedule;->NORMAL:[Lcom/regionlatina/radio/Schedule$Slot;

    new-array v0, v4, [Lcom/regionlatina/radio/Schedule$Slot;

    .line 28
    new-instance v2, Lcom/regionlatina/radio/Schedule$Slot;

    const/16 v14, 0x13

    const/16 v15, 0x16

    const-string v16, "El Mecedor Paisa"

    const-string v17, "Radio At\u00f3mica"

    move-object v12, v2

    move-object v13, v1

    invoke-direct/range {v12 .. v17}, Lcom/regionlatina/radio/Schedule$Slot;-><init>([IIILjava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v3

    sput-object v0, Lcom/regionlatina/radio/Schedule;->XMAS:[Lcom/regionlatina/radio/Schedule$Slot;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static describe(J)Ljava/lang/String;
    .locals 10

    const-string v0, "America/Guayaquil"

    .line 49
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    .line 50
    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p0, 0xb

    .line 51
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x3c

    const/16 p1, 0xc

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    add-int/2addr p0, p1

    .line 52
    invoke-static {v0, p0}, Lcom/regionlatina/radio/Schedule;->find(Ljava/util/Calendar;I)Lcom/regionlatina/radio/Schedule$Slot;

    move-result-object p1

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "."

    if-eqz p1, :cond_0

    const-string v3, "Ahora: "

    .line 55
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/regionlatina/radio/Schedule$Slot;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ". Retransmisi\u00f3n de "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/regionlatina/radio/Schedule$Slot;->source:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", hasta las "

    .line 56
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/regionlatina/radio/Schedule$Slot;->end:I

    invoke-static {p1}, Lcom/regionlatina/radio/Schedule;->hour(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string p1, "Ahora: programaci\u00f3n musical de Regi\u00f3n Latina, en vivo."

    .line 58
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const/4 p1, 0x0

    :goto_1
    const/4 v3, 0x7

    if-gt p1, v3, :cond_9

    .line 62
    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Calendar;

    const/4 v5, 0x5

    invoke-virtual {v4, v5, p1}, Ljava/util/Calendar;->add(II)V

    const/4 v6, 0x1

    .line 63
    invoke-virtual {v4, v6}, Ljava/util/Calendar;->get(I)I

    move-result v7

    const/4 v8, 0x2

    invoke-virtual {v4, v8}, Ljava/util/Calendar;->get(I)I

    move-result v8

    add-int/2addr v8, v6

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-static {v7, v8, v5}, Lcom/regionlatina/radio/Schedule;->xmas(III)Z

    move-result v5

    .line 64
    invoke-virtual {v4, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    .line 66
    new-instance v4, Ljava/util/ArrayList;

    sget-object v7, Lcom/regionlatina/radio/Schedule;->COMMON:[Lcom/regionlatina/radio/Schedule$Slot;

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v5, :cond_1

    sget-object v5, Lcom/regionlatina/radio/Schedule;->XMAS:[Lcom/regionlatina/radio/Schedule$Slot;

    goto :goto_2

    :cond_1
    sget-object v5, Lcom/regionlatina/radio/Schedule;->NORMAL:[Lcom/regionlatina/radio/Schedule$Slot;

    :goto_2
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 67
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :cond_2
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/regionlatina/radio/Schedule$Slot;

    invoke-virtual {v7, v3}, Lcom/regionlatina/radio/Schedule$Slot;->on(I)Z

    move-result v8

    if-eqz v8, :cond_2

    if-gtz p1, :cond_3

    iget v8, v7, Lcom/regionlatina/radio/Schedule$Slot;->start:I

    if-le v8, p0, :cond_2

    :cond_3
    if-eqz v5, :cond_4

    iget v8, v7, Lcom/regionlatina/radio/Schedule$Slot;->start:I

    iget v9, v5, Lcom/regionlatina/radio/Schedule$Slot;->start:I

    if-ge v8, v9, :cond_2

    :cond_4
    move-object v5, v7

    goto :goto_3

    :cond_5
    if-eqz v5, :cond_8

    if-nez p1, :cond_6

    const-string p0, "hoy"

    goto :goto_4

    :cond_6
    if-ne p1, v6, :cond_7

    const-string p0, "ma\u00f1ana"

    goto :goto_4

    .line 69
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "el "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/regionlatina/radio/Schedule;->DAYS:[Ljava/lang/String;

    sub-int/2addr v3, v6

    aget-object p1, p1, v3

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4
    const-string p1, " Sigue: "

    .line 70
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v5, Lcom/regionlatina/radio/Schedule$Slot;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " a las "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, v5, Lcom/regionlatina/radio/Schedule$Slot;->start:I

    invoke-static {p0}, Lcom/regionlatina/radio/Schedule;->hour(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_8
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_1

    .line 74
    :cond_9
    :goto_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static find(Ljava/util/Calendar;I)Lcom/regionlatina/radio/Schedule$Slot;
    .locals 7

    const/4 v0, 0x1

    .line 35
    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v1, v2, v0}, Lcom/regionlatina/radio/Schedule;->xmas(III)Z

    move-result v0

    const/4 v1, 0x7

    .line 36
    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    .line 37
    sget-object v1, Lcom/regionlatina/radio/Schedule;->COMMON:[Lcom/regionlatina/radio/Schedule$Slot;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    invoke-virtual {v5, p0}, Lcom/regionlatina/radio/Schedule$Slot;->on(I)Z

    move-result v6

    if-eqz v6, :cond_0

    iget v6, v5, Lcom/regionlatina/radio/Schedule$Slot;->start:I

    if-lt p1, v6, :cond_0

    iget v6, v5, Lcom/regionlatina/radio/Schedule$Slot;->end:I

    if-ge p1, v6, :cond_0

    return-object v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 38
    sget-object v0, Lcom/regionlatina/radio/Schedule;->XMAS:[Lcom/regionlatina/radio/Schedule$Slot;

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/regionlatina/radio/Schedule;->NORMAL:[Lcom/regionlatina/radio/Schedule$Slot;

    :goto_1
    array-length v1, v0

    :goto_2
    if-ge v3, v1, :cond_4

    aget-object v2, v0, v3

    invoke-virtual {v2, p0}, Lcom/regionlatina/radio/Schedule$Slot;->on(I)Z

    move-result v4

    if-eqz v4, :cond_3

    iget v4, v2, Lcom/regionlatina/radio/Schedule$Slot;->start:I

    if-lt p1, v4, :cond_3

    iget v4, v2, Lcom/regionlatina/radio/Schedule$Slot;->end:I

    if-ge p1, v4, :cond_3

    return-object v2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method static hour(I)Ljava/lang/String;
    .locals 4

    .line 43
    div-int/lit8 v0, p0, 0x3c

    rem-int/lit8 v0, v0, 0x18

    const/16 v1, 0xc

    if-ge v0, v1, :cond_0

    const-string v2, "am"

    goto :goto_0

    :cond_0
    const-string v2, "pm"

    :goto_0
    rem-int/2addr v0, v1

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v0

    .line 44
    :goto_1
    rem-int/lit8 p0, p0, 0x3c

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-nez p0, :cond_2

    const-string p0, ""

    goto :goto_2

    :cond_2
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, v3

    const-string p0, ":%02d"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static xmas(III)Z
    .locals 0

    mul-int/lit16 p0, p0, 0x2710

    mul-int/lit8 p1, p1, 0x64

    add-int/2addr p0, p1

    add-int/2addr p0, p2

    const p1, 0x1354c1b

    if-gt p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
