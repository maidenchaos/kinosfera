.class public final Lapp/maidensoul/watch/End;
.super Landroid/media/projection/MediaProjection$Callback;


# instance fields
.field service:Lapp/maidensoul/watch/Projection;


# direct methods
.method public constructor <init>(Lapp/maidensoul/watch/Projection;)V
    .registers 2

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    iput-object p1, p0, Lapp/maidensoul/watch/End;->service:Lapp/maidensoul/watch/Projection;

    return-void
.end method


# virtual methods
.method public onStop()V
    .registers 2

    iget-object v0, p0, Lapp/maidensoul/watch/End;->service:Lapp/maidensoul/watch/Projection;

    invoke-virtual {v0}, Landroid/app/Service;->stopSelf()V

    return-void
.end method
