.class public final synthetic Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lapp/maidensoul/watch/Main;


# direct methods
.method public synthetic constructor <init>(Lapp/maidensoul/watch/Main;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda7;->f$0:Lapp/maidensoul/watch/Main;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda7;->f$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {v0, p1, p2, p3}, Lapp/maidensoul/watch/Main;->lambda$5$app-kinosfera-watchalt-Main(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
