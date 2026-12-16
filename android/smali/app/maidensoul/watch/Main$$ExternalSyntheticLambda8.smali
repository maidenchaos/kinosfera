.class public final synthetic Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lapp/maidensoul/watch/Main;


# direct methods
.method public synthetic constructor <init>(Lapp/maidensoul/watch/Main;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda8;->f$0:Lapp/maidensoul/watch/Main;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda8;->f$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {v0, p1}, Lapp/maidensoul/watch/Main;->lambda$6$app-kinosfera-watchalt-Main(Landroid/media/MediaPlayer;)V

    return-void
.end method
