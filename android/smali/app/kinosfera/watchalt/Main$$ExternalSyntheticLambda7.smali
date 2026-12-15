.class public final synthetic Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lapp/kinosfera/watchalt/Main;


# direct methods
.method public synthetic constructor <init>(Lapp/kinosfera/watchalt/Main;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda7;->f$0:Lapp/kinosfera/watchalt/Main;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda7;->f$0:Lapp/kinosfera/watchalt/Main;

    invoke-virtual {v0, p1, p2, p3}, Lapp/kinosfera/watchalt/Main;->lambda$5$app-kinosfera-watchalt-Main(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
