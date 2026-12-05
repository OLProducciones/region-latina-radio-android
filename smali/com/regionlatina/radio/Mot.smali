.class public Lcom/regionlatina/radio/Mot;
.super Ljava/lang/Object;
.source "Mot.java"


# direct methods
.method public static show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 8

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v1, 0x28

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "Hoy es un buen d\u00eda para sonre\u00edr."

    const/16 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "Cada d\u00eda trae una nueva oportunidad."

    const/16 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "T\u00fa puedes con todo lo que te propongas."

    const/16 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "La m\u00fasica alegra el coraz\u00f3n."

    const/16 v3, 0x3

    aput-object v2, v1, v3

    const-string v2, "Respira hondo y disfruta el momento."

    const/16 v3, 0x4

    aput-object v2, v1, v3

    const-string v2, "Lo mejor est\u00e1 por venir."

    const/16 v3, 0x5

    aput-object v2, v1, v3

    const-string v2, "Gracias por acompa\u00f1arnos, eres parte de nuestra familia."

    const/16 v3, 0x6

    aput-object v2, v1, v3

    const-string v2, "Con buena m\u00fasica, todo se siente mejor."

    const/16 v3, 0x7

    aput-object v2, v1, v3

    const-string v2, "Un paso a la vez, as\u00ed se llega lejos."

    const/16 v3, 0x8

    aput-object v2, v1, v3

    const-string v2, "Hoy tu esfuerzo vale la pena."

    const/16 v3, 0x9

    aput-object v2, v1, v3

    const-string v2, "La variaci\u00f3n es el sabor, \u00a1disfruta!"

    const/16 v3, 0xa

    aput-object v2, v1, v3

    const-string v2, "Tu alegr\u00eda contagia a los dem\u00e1s."

    const/16 v3, 0xb

    aput-object v2, v1, v3

    const-string v2, "La vida es m\u00e1s bonita cuando se comparte."

    const/16 v3, 0xc

    aput-object v2, v1, v3

    const-string v2, "Una canci\u00f3n puede cambiarte el d\u00eda."

    const/16 v3, 0xd

    aput-object v2, v1, v3

    const-string v2, "Nunca est\u00e1s solo, la radio te acompa\u00f1a."

    const/16 v3, 0xe

    aput-object v2, v1, v3

    const-string v2, "Lo importante es seguir caminando."

    const/16 v3, 0xf

    aput-object v2, v1, v3

    const-string v2, "Agradece lo que tienes y sonr\u00ede por lo que viene."

    const/16 v3, 0x10

    aput-object v2, v1, v3

    const-string v2, "Cada ma\u00f1ana es una p\u00e1gina en blanco."

    const/16 v3, 0x11

    aput-object v2, v1, v3

    const-string v2, "La paciencia tambi\u00e9n es una forma de avanzar."

    const/16 v3, 0x12

    aput-object v2, v1, v3

    const-string v2, "Las peque\u00f1as cosas hacen los grandes d\u00edas."

    const/16 v3, 0x13

    aput-object v2, v1, v3

    const-string v2, "Que la m\u00fasica llene tu casa de alegr\u00eda."

    const/16 v3, 0x14

    aput-object v2, v1, v3

    const-string v2, "Hoy puedes ser la sonrisa de alguien m\u00e1s."

    const/16 v3, 0x15

    aput-object v2, v1, v3

    const-string v2, "Despu\u00e9s de la tormenta siempre sale el sol."

    const/16 v3, 0x16

    aput-object v2, v1, v3

    const-string v2, "Un buen amigo y una buena canci\u00f3n lo arreglan todo."

    const/16 v3, 0x17

    aput-object v2, v1, v3

    const-string v2, "Cree en ti, tienes m\u00e1s fuerza de la que imaginas."

    const/16 v3, 0x18

    aput-object v2, v1, v3

    const-string v2, "La constancia vence al cansancio."

    const/16 v3, 0x19

    aput-object v2, v1, v3

    const-string v2, "Disfruta hoy, que ma\u00f1ana ser\u00e1 otro regalo."

    const/16 v3, 0x1a

    aput-object v2, v1, v3

    const-string v2, "Tu familia, tu m\u00fasica, tu radio: aqu\u00ed estamos contigo."

    const/16 v3, 0x1b

    aput-object v2, v1, v3

    const-string v2, "Hablar con cari\u00f1o abre todas las puertas."

    const/16 v3, 0x1c

    aput-object v2, v1, v3

    const-string v2, "Que no te falte ritmo en el coraz\u00f3n."

    const/16 v3, 0x1d

    aput-object v2, v1, v3

    const-string v2, "Cada canci\u00f3n cuenta una historia, y t\u00fa eres parte de la nuestra."

    const/16 v3, 0x1e

    aput-object v2, v1, v3

    const-string v2, "Un d\u00eda a la vez, con calma y con fe."

    const/16 v3, 0x1f

    aput-object v2, v1, v3

    const-string v2, "Regalar una sonrisa no cuesta nada."

    const/16 v3, 0x20

    aput-object v2, v1, v3

    const-string v2, "Escuchar es una manera de querer."

    const/16 v3, 0x21

    aput-object v2, v1, v3

    const-string v2, "Quien da alegr\u00eda, la recibe de vuelta."

    const/16 v3, 0x22

    aput-object v2, v1, v3

    const-string v2, "Hoy es un d\u00eda perfecto para empezar de nuevo."

    const/16 v3, 0x23

    aput-object v2, v1, v3

    const-string v2, "La buena compa\u00f1\u00eda hace corto el camino."

    const/16 v3, 0x24

    aput-object v2, v1, v3

    const-string v2, "Baila aunque sea con el alma."

    const/16 v3, 0x25

    aput-object v2, v1, v3

    const-string v2, "Lo bueno de la vida se disfruta en buena compa\u00f1\u00eda."

    const/16 v3, 0x26

    aput-object v2, v1, v3

    const-string v2, "Gracias por estar al otro lado de la radio."

    const/16 v3, 0x27

    aput-object v2, v1, v3

    const-string v2, "rl"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    const-string v2, "mi"

    const/4 v3, -0x1

    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v5, v3, :cond_0

    add-int/lit8 v5, v5, 0x1

    const/16 v3, 0x28

    rem-int/2addr v5, v3

    :cond_0
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "mi"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x2

    invoke-virtual {p1, v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/regionlatina/radio/Welcome$1;

    invoke-direct {v1, v0}, Lcom/regionlatina/radio/Welcome$1;-><init>(Landroid/widget/TextView;)V

    const-wide/16 v2, 0x157c

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
