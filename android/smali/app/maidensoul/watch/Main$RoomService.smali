.class public final Lapp/maidensoul/watch/Main$RoomService;
.super Landroid/app/Service;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/maidensoul/watch/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RoomService"
.end annotation


# static fields
.field static volatile active:Ljava/lang/String;


# instance fields
.field final beat:Ljava/lang/Runnable;

.field final handler:Landroid/os/Handler;

.field key:Ljava/lang/String;

.field final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 341
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 344
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->handler:Landroid/os/Handler;

    .line 345
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->worker:Ljava/util/concurrent/ExecutorService;

    .line 347
    new-instance v0, Lapp/maidensoul/watch/Main$RoomService$1;

    invoke-direct {v0, p0}, Lapp/maidensoul/watch/Main$RoomService$1;-><init>(Lapp/maidensoul/watch/Main$RoomService;)V

    iput-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->beat:Ljava/lang/Runnable;

    .line 341
    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/String;Z)V
    .registers 8

    .line 351
    nop

    .line 353
    const/4 v0, 0x0

    :try_start_2
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 354
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 355
    const-string v2, "room"

    const/4 v3, 0x1

    aget-object v4, p0, v3

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "uid"

    const/4 v5, 0x2

    aget-object v5, p0, v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "name"

    const-string v5, "app"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "presence"

    const/4 v5, 0x3

    aget-object p0, p0, v5

    invoke-virtual {v2, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v2, "action"

    if-eqz p1, :cond_37

    const-string p1, "exitRoom"

    goto :goto_39

    :cond_37
    const-string p1, "keepRoom"

    :goto_39
    invoke-virtual {p0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 356
    new-instance p0, Ljava/net/URL;

    new-instance p1, Ljava/lang/StringBuilder;

    sget-object v2, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "api"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5c} :catch_c2
    .catchall {:try_start_2 .. :try_end_5c} :catchall_bb

    .line 357
    const/16 p1, 0x1388

    :try_start_5e
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 358
    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v2, "Content-Type"

    const-string v4, "application/json"

    invoke-virtual {p0, v2, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    const-string v2, "Origin"

    sget-object v4, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    sget-object v5, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v4, p1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_84} :catch_b8
    .catchall {:try_start_5e .. :try_end_84} :catchall_b4

    .line 360
    :try_start_84
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_88
    .catchall {:try_start_84 .. :try_end_88} :catchall_aa

    :try_start_88
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_95
    .catchall {:try_start_88 .. :try_end_95} :catchall_a3

    if-eqz p1, :cond_9a

    :try_start_97
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_9a
    .catchall {:try_start_97 .. :try_end_9a} :catchall_aa

    .line 361
    :cond_9a
    :try_start_9a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_9a .. :try_end_9d} :catch_b8
    .catchall {:try_start_9a .. :try_end_9d} :catchall_b4

    .line 362
    if-eqz p0, :cond_c8

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_c8

    .line 360
    :catchall_a3
    move-exception v0

    if-eqz p1, :cond_a9

    :try_start_a6
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_a9
    throw v0
    :try_end_aa
    .catchall {:try_start_a6 .. :try_end_aa} :catchall_aa

    :catchall_aa
    move-exception p1

    if-eqz v0, :cond_b3

    if-eq v0, p1, :cond_b2

    :try_start_af
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b2
    move-object p1, v0

    :cond_b3
    throw p1
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_b4} :catch_b8
    .catchall {:try_start_af .. :try_end_b4} :catchall_b4

    .line 362
    :catchall_b4
    move-exception p1

    move-object v0, p0

    move-object p0, p1

    goto :goto_bc

    :catch_b8
    move-exception p1

    move-object v0, p0

    goto :goto_c3

    :catchall_bb
    move-exception p0

    :goto_bc
    if-eqz v0, :cond_c1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_c1
    throw p0

    :catch_c2
    move-exception p0

    :goto_c3
    if-eqz v0, :cond_c8

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 363
    :cond_c8
    :goto_c8
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 346
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 4

    .line 387
    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lapp/maidensoul/watch/Main$RoomService;->beat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    sput-object v0, Lapp/maidensoul/watch/Main$RoomService;->active:Ljava/lang/String;

    iget-object v1, p0, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lapp/maidensoul/watch/Main$RoomService;->ping(Ljava/lang/String;Z)V

    iput-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 10

    .line 366
    if-nez p1, :cond_4

    const/4 p2, 0x0

    goto :goto_a

    :cond_4
    const-string p2, "key"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 367
    :goto_a
    const/4 p3, 0x2

    if-nez p2, :cond_11

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main$RoomService;->stopSelf()V

    return p3

    .line 368
    :cond_11
    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_23

    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lapp/maidensoul/watch/Main$RoomService;->ping(Ljava/lang/String;Z)V

    .line 369
    :cond_23
    iput-object p2, p0, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v1

    sput-object p2, Lapp/maidensoul/watch/Main$RoomService;->active:Ljava/lang/String;

    .line 370
    const-string p2, "talk"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_42

    const-string p1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main$RoomService;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_42

    move p1, v1

    goto :goto_43

    :cond_42
    move p1, v0

    .line 371
    :goto_43
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 373
    const/16 v2, 0x1a

    if-lt p2, v2, :cond_63

    .line 374
    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {p0, v2}, Lapp/maidensoul/watch/Main$RoomService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    new-instance v3, Landroid/app/NotificationChannel;

    const-string v4, "\u041a\u043e\u043c\u043d\u0430\u0442\u0430"

    const-string v5, "rooms"

    invoke-direct {v3, v5, v4, p3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 375
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 376
    goto :goto_68

    :cond_63
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 377
    :goto_68
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lapp/maidensoul/watch/Main;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v4, 0x20000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    .line 378
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    const v2, 0x1080024

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "Maidensoul"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 379
    if-eqz p1, :cond_8b

    const-string v2, "\u0413\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0439 \u0447\u0430\u0442 \u0432 \u043a\u043e\u043c\u043d\u0430\u0442\u0435"

    goto :goto_8d

    :cond_8b
    const-string v2, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f \u0432 \u043a\u043e\u043c\u043d\u0430\u0442\u0443"

    :goto_8d
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/high16 v2, 0x4000000

    invoke-static {p0, v0, v3, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    .line 378
    nop

    .line 381
    const/16 v2, 0x1d

    const/16 v3, 0x8

    if-lt p2, v2, :cond_b4

    if-eqz p1, :cond_ae

    const/16 p1, 0x1e

    if-lt p2, p1, :cond_ae

    const/16 v0, 0x80

    :cond_ae
    or-int p1, p3, v0

    :try_start_b0
    invoke-virtual {p0, v3, v1, p1}, Lapp/maidensoul/watch/Main$RoomService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_b8

    :cond_b4
    invoke-virtual {p0, v3, v1}, Lapp/maidensoul/watch/Main$RoomService;->startForeground(ILandroid/app/Notification;)V
    :try_end_b7
    .catch Ljava/lang/RuntimeException; {:try_start_b0 .. :try_end_b7} :catch_c9

    .line 382
    nop

    .line 383
    :goto_b8
    iget-object p1, p0, Lapp/maidensoul/watch/Main$RoomService;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lapp/maidensoul/watch/Main$RoomService;->beat:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lapp/maidensoul/watch/Main$RoomService;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lapp/maidensoul/watch/Main$RoomService;->beat:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2ee0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 384
    return p3

    .line 382
    :catch_c9
    move-exception p1

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main$RoomService;->stopSelf()V

    return p3
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .registers 2

    .line 386
    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main$RoomService;->stopSelf()V

    return-void
.end method

.method ping(Ljava/lang/String;Z)V
    .registers 5

    .line 349
    if-eqz p1, :cond_16

    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_16

    .line 350
    :cond_b
    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/maidensoul/watch/Main$RoomService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lapp/maidensoul/watch/Main$RoomService$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 364
    return-void

    .line 349
    :cond_16
    :goto_16
    return-void
.end method
