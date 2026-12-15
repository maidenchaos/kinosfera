.class public final synthetic Lapp/kinosfera/watchalt/Main$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Landroid/webkit/WebView;

.field public final synthetic f$1:[Landroid/webkit/WebMessagePort;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/WebView;[Landroid/webkit/WebMessagePort;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$1$$ExternalSyntheticLambda0;->f$0:Landroid/webkit/WebView;

    iput-object p2, p0, Lapp/kinosfera/watchalt/Main$1$$ExternalSyntheticLambda0;->f$1:[Landroid/webkit/WebMessagePort;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$1$$ExternalSyntheticLambda0;->f$0:Landroid/webkit/WebView;

    iget-object v1, p0, Lapp/kinosfera/watchalt/Main$1$$ExternalSyntheticLambda0;->f$1:[Landroid/webkit/WebMessagePort;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lapp/kinosfera/watchalt/Main$1;->lambda$0(Landroid/webkit/WebView;[Landroid/webkit/WebMessagePort;Ljava/lang/String;)V

    return-void
.end method
