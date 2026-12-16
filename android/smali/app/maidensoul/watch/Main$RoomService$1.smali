.class Lapp/maidensoul/watch/Main$RoomService$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/maidensoul/watch/Main$RoomService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/maidensoul/watch/Main$RoomService;


# direct methods
.method constructor <init>(Lapp/maidensoul/watch/Main$RoomService;)V
    .registers 2

    .line 347
    iput-object p1, p0, Lapp/maidensoul/watch/Main$RoomService$1;->this$1:Lapp/maidensoul/watch/Main$RoomService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 347
    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService$1;->this$1:Lapp/maidensoul/watch/Main$RoomService;

    iget-object v0, v0, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService$1;->this$1:Lapp/maidensoul/watch/Main$RoomService;

    iget-object v1, p0, Lapp/maidensoul/watch/Main$RoomService$1;->this$1:Lapp/maidensoul/watch/Main$RoomService;

    iget-object v1, v1, Lapp/maidensoul/watch/Main$RoomService;->key:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lapp/maidensoul/watch/Main$RoomService;->ping(Ljava/lang/String;Z)V

    iget-object v0, p0, Lapp/maidensoul/watch/Main$RoomService$1;->this$1:Lapp/maidensoul/watch/Main$RoomService;

    iget-object v0, v0, Lapp/maidensoul/watch/Main$RoomService;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x3a98

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_19
    return-void
.end method
