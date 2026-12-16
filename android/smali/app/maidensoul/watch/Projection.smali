.class public final Lapp/maidensoul/watch/Projection;
.super Landroid/app/Service;

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/webkit/ValueCallback;


# static fields
.field static activity:Lapp/maidensoul/watch/Main;

.field static fast:Z

.field static url:Ljava/lang/String;


# instance fields
.field busy:Z

.field callback:Lapp/maidensoul/watch/End;

.field display:Landroid/hardware/display/VirtualDisplay;

.field handler:Landroid/os/Handler;

.field projection:Landroid/media/projection/MediaProjection;

.field reader:Landroid/media/ImageReader;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static cancel(Lapp/maidensoul/watch/Main;)V
    .registers 3

    sget-object v0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    if-ne p0, v0, :cond_11

    const/4 v0, 0x0

    sput-object v0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/maidensoul/watch/Projection;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    :cond_11
    return-void
.end method

.method static ended()V
    .registers 4

    sget-object v0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    if-eqz v0, :cond_10

    const/4 v1, 0x0

    sput-object v1, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    iget-object v0, v0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    if-eqz v0, :cond_10

    const-string v2, "window.kinoFrame?.(null)"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_10
    return-void
.end method

.method static link(Lapp/maidensoul/watch/Main;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "kinosfera://screen/stop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {p0}, Lapp/maidensoul/watch/Projection;->cancel(Lapp/maidensoul/watch/Main;)V

    goto :goto_4d

    :cond_c
    const-string v0, "kinosfera://screen/start60"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lapp/maidensoul/watch/Projection;->fast:Z

    if-nez v0, :cond_1f

    const-string v0, "kinosfera://screen/start"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    return v0

    :cond_1f
    sget-object v0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    if-nez v0, :cond_4d

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4d

    sget-object v1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4d

    sput-object v0, Lapp/maidensoul/watch/Projection;->url:Ljava/lang/String;

    sput-object p0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    :try_start_37
    const-string v1, "media_projection"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {v1}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x72

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_48} :catch_49

    goto :goto_4d

    :catch_49
    move-exception v0

    invoke-static {}, Lapp/maidensoul/watch/Projection;->ended()V

    :cond_4d
    :goto_4d
    const/4 v0, 0x1

    return v0
.end method

.method static result(Lapp/maidensoul/watch/Main;ILandroid/content/Intent;)V
    .registers 6

    sget-object v0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    if-ne p0, v0, :cond_27

    const/4 v0, -0x1

    if-ne p1, v0, :cond_24

    if-eqz p2, :cond_24

    :try_start_9
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/maidensoul/watch/Projection;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "grant"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1f

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_27

    :cond_1f
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_22} :catch_23

    goto :goto_27

    :catch_23
    move-exception v0

    :cond_24
    invoke-static {}, Lapp/maidensoul/watch/Projection;->ended()V

    :cond_27
    :goto_27
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .registers 3

    iget-object v0, p0, Lapp/maidensoul/watch/Projection;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_7
    iget-object v0, p0, Lapp/maidensoul/watch/Projection;->display:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    :cond_e
    iget-object v0, p0, Lapp/maidensoul/watch/Projection;->reader:Landroid/media/ImageReader;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    :cond_15
    iget-object v0, p0, Lapp/maidensoul/watch/Projection;->projection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_23

    iget-object v1, p0, Lapp/maidensoul/watch/Projection;->callback:Lapp/maidensoul/watch/End;

    if-eqz v1, :cond_20

    invoke-virtual {v0, v1}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V

    :cond_20
    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    :cond_23
    invoke-static {}, Lapp/maidensoul/watch/Projection;->ended()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/Object;)V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/maidensoul/watch/Projection;->busy:Z

    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    :cond_e
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 16

    :try_start_0
    const-string v0, "screen"

    const-string v1, "\u0414\u0435\u043c\u043e\u043d\u0441\u0442\u0440\u0430\u0446\u0438\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_21

    new-instance v2, Landroid/app/NotificationChannel;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v1, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v3, "notification"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    invoke-virtual {v3, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_26

    :cond_21
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_26
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    const v3, 0x1080017

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    const/16 v3, 0x3a7

    invoke-virtual {p0, v3, v2}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    sget-object v0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    if-eqz v0, :cond_a2

    const-string v0, "grant"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    const-string v1, "media_projection"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/projection/MediaProjectionManager;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object v0

    iput-object v0, p0, Lapp/maidensoul/watch/Projection;->projection:Landroid/media/projection/MediaProjection;

    new-instance v8, Landroid/os/Handler;

    invoke-direct {v8}, Landroid/os/Handler;-><init>()V

    iput-object v8, p0, Lapp/maidensoul/watch/Projection;->handler:Landroid/os/Handler;

    new-instance v1, Lapp/maidensoul/watch/End;

    invoke-direct {v1, p0}, Lapp/maidensoul/watch/End;-><init>(Lapp/maidensoul/watch/Projection;)V

    iput-object v1, p0, Lapp/maidensoul/watch/Projection;->callback:Lapp/maidensoul/watch/End;

    invoke-virtual {v0, v1, v8}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v4, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    sget-boolean v5, Lapp/maidensoul/watch/Projection;->fast:Z

    if-eqz v5, :cond_79

    const/16 v5, 0x2d0

    goto :goto_7b

    :cond_79
    const/16 v5, 0x360

    :goto_7b
    if-gt v2, v3, :cond_82

    mul-int v2, v2, v5

    div-int/2addr v2, v3

    move v3, v5

    goto :goto_86

    :cond_82
    mul-int v3, v3, v5

    div-int/2addr v3, v2

    move v2, v5

    :goto_86
    const/4 v5, 0x1

    const/4 v6, 0x2

    invoke-static {v2, v3, v5, v6}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v1

    iput-object v1, p0, Lapp/maidensoul/watch/Projection;->reader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v6

    const-string v1, "Maidensoul"

    const/16 v5, 0x10

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v1

    iput-object v1, p0, Lapp/maidensoul/watch/Projection;->display:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v8, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a0} :catch_a1

    goto :goto_a5

    :catch_a1
    move-exception v0

    :cond_a2
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    :goto_a5
    const/4 v0, 0x2

    return v0
.end method

.method public run()V
    .registers 11

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sget-object v0, Lapp/maidensoul/watch/Projection;->activity:Lapp/maidensoul/watch/Main;

    if-eqz v0, :cond_8b

    iget-object v0, v0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lapp/maidensoul/watch/Projection;->url:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8b

    iget-boolean v1, p0, Lapp/maidensoul/watch/Projection;->busy:Z

    if-nez v1, :cond_7a

    iget-object v1, p0, Lapp/maidensoul/watch/Projection;->reader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v1

    if-eqz v1, :cond_7a

    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v4

    div-int/lit8 v4, v4, 0x4

    invoke-virtual {v1}, Landroid/media/Image;->getHeight()I

    move-result v5

    invoke-virtual {v1}, Landroid/media/Image;->getWidth()I

    move-result v6

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    invoke-virtual {v1}, Landroid/media/Image;->close()V

    invoke-static {v7, v3, v3, v6, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eq v7, v2, :cond_50

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    :cond_50
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x3b

    invoke-virtual {v2, v3, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    const-string v2, "window.kinoFrame?.(\'"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v1, "\')"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v1, 0x1

    iput-boolean v1, p0, Lapp/maidensoul/watch/Projection;->busy:Z

    invoke-virtual {v0, v2, p0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_7a
    iget-object v0, p0, Lapp/maidensoul/watch/Projection;->handler:Landroid/os/Handler;

    sget-boolean v1, Lapp/maidensoul/watch/Projection;->fast:Z

    if-eqz v1, :cond_83

    const-wide/16 v1, 0x10

    goto :goto_85

    :cond_83
    const-wide/16 v1, 0x21

    :goto_85
    add-long/2addr v1, v8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_89} :catch_8a

    return-void

    :catch_8a
    move-exception v0

    :cond_8b
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void
.end method
