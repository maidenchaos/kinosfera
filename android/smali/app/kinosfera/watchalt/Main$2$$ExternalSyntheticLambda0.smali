.class public final synthetic Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/kinosfera/watchalt/Main$2;

.field public final synthetic f$1:Landroid/webkit/WebView;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/kinosfera/watchalt/Main$2;Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;->f$0:Lapp/kinosfera/watchalt/Main$2;

    iput-object p2, p0, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    iput-object p3, p0, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;->f$0:Lapp/kinosfera/watchalt/Main$2;

    iget-object v1, p0, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    iget-object v2, p0, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lapp/kinosfera/watchalt/Main$2;->lambda$0$app-kinosfera-watchalt-Main$2(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
