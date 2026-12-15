.class public final synthetic Lapp/kinosfera/watchalt/Main$RoomService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$RoomService$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-boolean p2, p0, Lapp/kinosfera/watchalt/Main$RoomService$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$RoomService$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-boolean v1, p0, Lapp/kinosfera/watchalt/Main$RoomService$$ExternalSyntheticLambda0;->f$1:Z

    invoke-static {v0, v1}, Lapp/kinosfera/watchalt/Main$RoomService;->lambda$0(Ljava/lang/String;Z)V

    return-void
.end method
