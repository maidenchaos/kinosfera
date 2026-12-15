.class public final Lapp/kinosfera/watchalt/End;
.super Landroid/media/projection/MediaProjection$Callback;
.field service:Lapp/kinosfera/watchalt/Projection;
.method public constructor <init>(Lapp/kinosfera/watchalt/Projection;)V
.locals 0
invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V
iput-object p1,p0,Lapp/kinosfera/watchalt/End;->service:Lapp/kinosfera/watchalt/Projection;
return-void
.end method
.method public onStop()V
.locals 1
iget-object v0,p0,Lapp/kinosfera/watchalt/End;->service:Lapp/kinosfera/watchalt/Projection;
invoke-virtual {v0}, Landroid/app/Service;->stopSelf()V
return-void
.end method
