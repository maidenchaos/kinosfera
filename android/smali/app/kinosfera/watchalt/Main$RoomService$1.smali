.class Lapp/kinosfera/watchalt/Main$RoomService$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/kinosfera/watchalt/Main$RoomService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/kinosfera/watchalt/Main$RoomService;


# direct methods
.method constructor <init>(Lapp/kinosfera/watchalt/Main$RoomService;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$RoomService$1;->this$1:Lapp/kinosfera/watchalt/Main$RoomService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 347
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$RoomService$1;->this$1:Lapp/kinosfera/watchalt/Main$RoomService;

    iget-object v0, v0, Lapp/kinosfera/watchalt/Main$RoomService;->key:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$RoomService$1;->this$1:Lapp/kinosfera/watchalt/Main$RoomService;

    iget-object v1, p0, Lapp/kinosfera/watchalt/Main$RoomService$1;->this$1:Lapp/kinosfera/watchalt/Main$RoomService;

    iget-object v1, v1, Lapp/kinosfera/watchalt/Main$RoomService;->key:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lapp/kinosfera/watchalt/Main$RoomService;->ping(Ljava/lang/String;Z)V

    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$RoomService$1;->this$1:Lapp/kinosfera/watchalt/Main$RoomService;

    iget-object v0, v0, Lapp/kinosfera/watchalt/Main$RoomService;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x3a98

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
