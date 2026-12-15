.class Lapp/kinosfera/watchalt/Main$2;
.super Landroid/webkit/WebViewClient;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/kinosfera/watchalt/Main;->browse(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/kinosfera/watchalt/Main;

.field private final synthetic val$youtube:Z


# direct methods
.method constructor <init>(Lapp/kinosfera/watchalt/Main;Z)V
    .locals 0

    .line 179
    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$2;->this$0:Lapp/kinosfera/watchalt/Main;

    iput-boolean p2, p0, Lapp/kinosfera/watchalt/Main$2;->val$youtube:Z

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .locals 0

    .line 191
    invoke-virtual {p0, p1, p2}, Lapp/kinosfera/watchalt/Main$2;->pick(Landroid/webkit/WebView;Ljava/lang/String;)Z

    return-void
.end method

.method synthetic lambda$0$app-kinosfera-watchalt-Main$2(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 188
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$2;->this$0:Lapp/kinosfera/watchalt/Main;

    iget-object v0, v0, Lapp/kinosfera/watchalt/Main;->popup:Landroid/webkit/WebView;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$2;->this$0:Lapp/kinosfera/watchalt/Main;

    invoke-virtual {p1, p2}, Lapp/kinosfera/watchalt/Main;->sendVideo(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method pick(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    .line 181
    const-string v0, "https://www.google.com/url?"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 182
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 183
    if-nez v0, :cond_0

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "q"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 184
    :cond_0
    if-eqz v0, :cond_1

    move-object p2, v0

    .line 186
    :cond_1
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$2;->this$0:Lapp/kinosfera/watchalt/Main;

    invoke-virtual {v0, p2}, Lapp/kinosfera/watchalt/Main;->video(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 187
    iget-boolean v0, p0, Lapp/kinosfera/watchalt/Main$2;->val$youtube:Z

    if-eqz v0, :cond_3

    if-eqz p2, :cond_3

    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$2;->this$0:Lapp/kinosfera/watchalt/Main;

    iget-object v0, v0, Lapp/kinosfera/watchalt/Main;->popup:Landroid/webkit/WebView;

    if-eq p1, v0, :cond_2

    goto :goto_0

    .line 188
    :cond_2
    new-instance v0, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lapp/kinosfera/watchalt/Main$2$$ExternalSyntheticLambda0;-><init>(Lapp/kinosfera/watchalt/Main$2;Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1

    .line 187
    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 2

    .line 190
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1, v0}, Lapp/kinosfera/watchalt/Main$2;->pick(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
