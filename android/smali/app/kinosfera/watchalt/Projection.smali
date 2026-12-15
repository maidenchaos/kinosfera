.class public final Lapp/kinosfera/watchalt/Projection;
.super Landroid/app/Service;
.implements Ljava/lang/Runnable;
.implements Landroid/webkit/ValueCallback;
.field static activity:Lapp/kinosfera/watchalt/Main;
.field static url:Ljava/lang/String;
.field projection:Landroid/media/projection/MediaProjection;
.field reader:Landroid/media/ImageReader;
.field display:Landroid/hardware/display/VirtualDisplay;
.field handler:Landroid/os/Handler;
.field callback:Lapp/kinosfera/watchalt/End;
.field busy:Z

.method public constructor <init>()V
.locals 0
invoke-direct {p0}, Landroid/app/Service;-><init>()V
return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
.locals 1
const/4 v0,0x0
return-object v0
.end method

.method static cancel(Lapp/kinosfera/watchalt/Main;)V
.locals 2
sget-object v0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
if-ne p0,v0,:end
const/4 v0,0
sput-object v0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
new-instance v0,Landroid/content/Intent;
const-class v1,Lapp/kinosfera/watchalt/Projection;
invoke-direct {v0,p0,v1},Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
invoke-virtual {p0,v0},Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
:end
return-void
.end method

.method static link(Lapp/kinosfera/watchalt/Main;Ljava/lang/String;)Z
.locals 4
const-string v0,"kinosfera://screen/stop"
invoke-virtual {v0,p1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0,:start
invoke-static {p0},Lapp/kinosfera/watchalt/Projection;->cancel(Lapp/kinosfera/watchalt/Main;)V
goto :yes
:start
const-string v0,"kinosfera://screen/start"
invoke-virtual {v0,p1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-nez v0,:valid
return v0
:valid
sget-object v0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
if-nez v0,:yes
iget-object v0,p0,Lapp/kinosfera/watchalt/Main;->page:Landroid/webkit/WebView;
invoke-virtual {v0},Landroid/webkit/WebView;->getUrl()Ljava/lang/String;
move-result-object v0
if-eqz v0,:yes
sget-object v1,Lapp/kinosfera/watchalt/Main;->site:Ljava/lang/String;
invoke-virtual {v0,v1},Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
move-result v2
if-eqz v2,:yes
sput-object v0,Lapp/kinosfera/watchalt/Projection;->url:Ljava/lang/String;
sput-object p0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
:try
const-string v1,"media_projection"
invoke-virtual {p0,v1},Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
move-result-object v1
check-cast v1,Landroid/media/projection/MediaProjectionManager;
invoke-virtual {v1},Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;
move-result-object v1
const/16 v2,0x72
invoke-virtual {p0,v1,v2},Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
:done
.catch Ljava/lang/Exception; {:try .. :done} :err
goto :yes
:err
move-exception v0
invoke-static {},Lapp/kinosfera/watchalt/Projection;->ended()V
:yes
const/4 v0,1
return v0
.end method

.method static result(Lapp/kinosfera/watchalt/Main;ILandroid/content/Intent;)V
.locals 3
sget-object v0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
if-ne p0,v0,:end
const/4 v0,-1
if-ne p1,v0,:cancel
if-eqz p2,:cancel
:try
new-instance v0,Landroid/content/Intent;
const-class v1,Lapp/kinosfera/watchalt/Projection;
invoke-direct {v0,p0,v1},Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
const-string v1,"grant"
invoke-virtual {v0,v1,p2},Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
sget v1,Landroid/os/Build$VERSION;->SDK_INT:I
const/16 v2,26
if-lt v1,v2,:old
invoke-virtual {p0,v0},Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
goto :end
:old
invoke-virtual {p0,v0},Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
:done
.catch Ljava/lang/Exception; {:try .. :done} :err
goto :end
:err
move-exception v0
:cancel
invoke-static {},Lapp/kinosfera/watchalt/Projection;->ended()V
:end
return-void
.end method

.method static ended()V
.locals 4
sget-object v0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
if-eqz v0,:end
const/4 v1,0
sput-object v1,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
iget-object v0,v0,Lapp/kinosfera/watchalt/Main;->page:Landroid/webkit/WebView;
if-eqz v0,:end
const-string v2,"window.kinoFrame?.(null)"
invoke-virtual {v0,v2,v1},Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
:end
return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
.locals 12
:try
const-string v0,"screen"
const-string v1,"Демонстрация экрана"
sget v2,Landroid/os/Build$VERSION;->SDK_INT:I
const/16 v3,26
if-lt v2,v3,:old
new-instance v2,Landroid/app/NotificationChannel;
const/4 v3,2
invoke-direct {v2,v0,v1,v3},Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
const-string v3,"notification"
invoke-virtual {p0,v3},Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
move-result-object v3
check-cast v3,Landroid/app/NotificationManager;
invoke-virtual {v3,v2},Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
new-instance v2,Landroid/app/Notification$Builder;
invoke-direct {v2,p0,v0},Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
goto :notify
:old
new-instance v2,Landroid/app/Notification$Builder;
invoke-direct {v2,p0},Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V
:notify
invoke-virtual {v2,v1},Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
const v3,0x1080017
invoke-virtual {v2,v3},Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
invoke-virtual {v2},Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
move-result-object v2
const/16 v3,935
invoke-virtual {p0,v3,v2},Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
sget-object v0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
if-eqz v0,:stop
const-string v0,"grant"
invoke-virtual {p1,v0},Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0,Landroid/content/Intent;
const-string v1,"media_projection"
invoke-virtual {p0,v1},Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
move-result-object v1
check-cast v1,Landroid/media/projection/MediaProjectionManager;
const/4 v2,-1
invoke-virtual {v1,v2,v0},Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;
move-result-object v0
iput-object v0,p0,Lapp/kinosfera/watchalt/Projection;->projection:Landroid/media/projection/MediaProjection;
new-instance v8,Landroid/os/Handler;
invoke-direct {v8},Landroid/os/Handler;-><init>()V
iput-object v8,p0,Lapp/kinosfera/watchalt/Projection;->handler:Landroid/os/Handler;
new-instance v1,Lapp/kinosfera/watchalt/End;
invoke-direct {v1,p0},Lapp/kinosfera/watchalt/End;-><init>(Lapp/kinosfera/watchalt/Projection;)V
iput-object v1,p0,Lapp/kinosfera/watchalt/Projection;->callback:Lapp/kinosfera/watchalt/End;
invoke-virtual {v0,v1,v8},Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V
invoke-virtual {p0},Landroid/content/Context;->getResources()Landroid/content/res/Resources;
move-result-object v1
invoke-virtual {v1},Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
move-result-object v1
iget v2,v1,Landroid/util/DisplayMetrics;->widthPixels:I
iget v3,v1,Landroid/util/DisplayMetrics;->heightPixels:I
iget v4,v1,Landroid/util/DisplayMetrics;->densityDpi:I
const/16 v5,960
if-gt v2,v3,:land
mul-int v2,v2,v5
div-int/2addr v2,v3
move v3,v5
goto :size
:land
mul-int v3,v3,v5
div-int/2addr v3,v2
move v2,v5
:size
const/4 v5,1
const/4 v6,2
invoke-static {v2,v3,v5,v6},Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;
move-result-object v1
iput-object v1,p0,Lapp/kinosfera/watchalt/Projection;->reader:Landroid/media/ImageReader;
invoke-virtual {v1},Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;
move-result-object v6
const-string v1,"Kinosfera"
const/16 v5,16
const/4 v7,0
invoke-virtual/range {v0 .. v8},Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;
move-result-object v1
iput-object v1,p0,Lapp/kinosfera/watchalt/Projection;->display:Landroid/hardware/display/VirtualDisplay;
invoke-virtual {v8,p0},Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
:done
.catch Ljava/lang/Exception; {:try .. :done} :err
goto :end
:err
move-exception v0
:stop
invoke-virtual {p0},Landroid/app/Service;->stopSelf()V
:end
const/4 v0,2
return v0
.end method
.method public run()V
.locals 10
:try
sget-object v0,Lapp/kinosfera/watchalt/Projection;->activity:Lapp/kinosfera/watchalt/Main;
if-eqz v0,:stop
iget-object v0,v0,Lapp/kinosfera/watchalt/Main;->page:Landroid/webkit/WebView;
invoke-virtual {v0},Landroid/webkit/WebView;->getUrl()Ljava/lang/String;
move-result-object v1
sget-object v2,Lapp/kinosfera/watchalt/Projection;->url:Ljava/lang/String;
invoke-virtual {v2,v1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1,:stop
iget-boolean v1,p0,Lapp/kinosfera/watchalt/Projection;->busy:Z
if-nez v1,:next
iget-object v1,p0,Lapp/kinosfera/watchalt/Projection;->reader:Landroid/media/ImageReader;
invoke-virtual {v1},Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;
move-result-object v1
if-eqz v1,:next
invoke-virtual {v1},Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;
move-result-object v2
const/4 v3,0
aget-object v2,v2,v3
invoke-virtual {v2},Landroid/media/Image$Plane;->getRowStride()I
move-result v4
div-int/lit8 v4,v4,4
invoke-virtual {v1},Landroid/media/Image;->getHeight()I
move-result v5
invoke-virtual {v1},Landroid/media/Image;->getWidth()I
move-result v6
sget-object v7,Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
invoke-static {v4,v5,v7},Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
move-result-object v7
invoke-virtual {v2},Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
move-result-object v2
invoke-virtual {v7,v2},Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V
invoke-virtual {v1},Landroid/media/Image;->close()V
invoke-static {v7,v3,v3,v6,v5},Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
move-result-object v2
if-eq v7,v2,:encode
invoke-virtual {v7},Landroid/graphics/Bitmap;->recycle()V
:encode
new-instance v1,Ljava/io/ByteArrayOutputStream;
invoke-direct {v1},Ljava/io/ByteArrayOutputStream;-><init>()V
sget-object v3,Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
const/16 v4,65
invoke-virtual {v2,v3,v4,v1},Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
invoke-virtual {v2},Landroid/graphics/Bitmap;->recycle()V
invoke-virtual {v1},Ljava/io/ByteArrayOutputStream;->toByteArray()[B
move-result-object v1
const/4 v2,2
invoke-static {v1,v2},Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
move-result-object v1
const-string v2,"window.kinoFrame?.('"
invoke-virtual {v2,v1},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
move-result-object v2
const-string v1,"')"
invoke-virtual {v2,v1},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
move-result-object v2
const/4 v1,1
iput-boolean v1,p0,Lapp/kinosfera/watchalt/Projection;->busy:Z
invoke-virtual {v0,v2,p0},Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
:next
iget-object v0,p0,Lapp/kinosfera/watchalt/Projection;->handler:Landroid/os/Handler;
const-wide/16 v1,150
invoke-virtual {v0,p0,v1,v2},Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
:done
.catch Ljava/lang/Exception; {:try .. :done} :err
return-void
:err
move-exception v0
:stop
invoke-virtual {p0},Landroid/app/Service;->stopSelf()V
return-void
.end method

.method public onReceiveValue(Ljava/lang/Object;)V
.locals 1
const/4 v0,0
iput-boolean v0,p0,Lapp/kinosfera/watchalt/Projection;->busy:Z
const-string v0,"true"
invoke-virtual {v0,p1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-nez v0,:end
invoke-virtual {p0},Landroid/app/Service;->stopSelf()V
:end
return-void
.end method

.method public onDestroy()V
.locals 2
iget-object v0,p0,Lapp/kinosfera/watchalt/Projection;->handler:Landroid/os/Handler;
if-eqz v0,:display
invoke-virtual {v0,p0},Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
:display
iget-object v0,p0,Lapp/kinosfera/watchalt/Projection;->display:Landroid/hardware/display/VirtualDisplay;
if-eqz v0,:reader
invoke-virtual {v0},Landroid/hardware/display/VirtualDisplay;->release()V
:reader
iget-object v0,p0,Lapp/kinosfera/watchalt/Projection;->reader:Landroid/media/ImageReader;
if-eqz v0,:projection
invoke-virtual {v0},Landroid/media/ImageReader;->close()V
:projection
iget-object v0,p0,Lapp/kinosfera/watchalt/Projection;->projection:Landroid/media/projection/MediaProjection;
if-eqz v0,:end
iget-object v1,p0,Lapp/kinosfera/watchalt/Projection;->callback:Lapp/kinosfera/watchalt/End;
if-eqz v1,:halt
invoke-virtual {v0,v1},Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V
:halt
invoke-virtual {v0},Landroid/media/projection/MediaProjection;->stop()V
:end
invoke-static {},Lapp/kinosfera/watchalt/Projection;->ended()V
invoke-super {p0},Landroid/app/Service;->onDestroy()V
return-void
.end method
