.class Lapp/maidensoul/watch/Main$1;
.super Landroid/webkit/WebViewClient;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/maidensoul/watch/Main;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/maidensoul/watch/Main;


# direct methods
.method constructor <init>(Lapp/maidensoul/watch/Main;)V
    .registers 2

    .line 82
    iput-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;
    .registers 1

    .line 82
    iget-object p0, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    return-object p0
.end method

.method static synthetic lambda$0(Landroid/webkit/WebView;[Landroid/webkit/WebMessagePort;Ljava/lang/String;)V
    .registers 4

    .line 112
    new-instance p2, Landroid/webkit/WebMessage;

    const/4 v0, 0x1

    aget-object p1, p1, v0

    filled-new-array {p1}, [Landroid/webkit/WebMessagePort;

    move-result-object p1

    const-string v0, "kino-native"

    invoke-direct {p2, v0, p1}, Landroid/webkit/WebMessage;-><init>(Ljava/lang/String;[Landroid/webkit/WebMessagePort;)V

    sget-object p1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Landroid/webkit/WebView;->postWebMessage(Landroid/webkit/WebMessage;Landroid/net/Uri;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5

    .line 87
    sget-object v0, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 88
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "?room="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_29

    iget-object p2, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {p2}, Lapp/maidensoul/watch/Main;->endRoom()V

    .line 89
    :cond_29
    iget-object p2, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    iget-object p2, p2, Lapp/maidensoul/watch/Main;->port:Landroid/webkit/WebMessagePort;

    if-eqz p2, :cond_36

    iget-object p2, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    iget-object p2, p2, Lapp/maidensoul/watch/Main;->port:Landroid/webkit/WebMessagePort;

    invoke-virtual {p2}, Landroid/webkit/WebMessagePort;->close()V

    .line 90
    :cond_36
    invoke-virtual {p1}, Landroid/webkit/WebView;->createWebMessageChannel()[Landroid/webkit/WebMessagePort;

    move-result-object p2

    .line 91
    iget-object v0, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    const/4 v1, 0x0

    aget-object v1, p2, v1

    iput-object v1, v0, Lapp/maidensoul/watch/Main;->port:Landroid/webkit/WebMessagePort;

    .line 92
    iget-object v0, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    iget-object v0, v0, Lapp/maidensoul/watch/Main;->port:Landroid/webkit/WebMessagePort;

    new-instance v1, Lapp/maidensoul/watch/Main$1$1;

    invoke-direct {v1, p0}, Lapp/maidensoul/watch/Main$1$1;-><init>(Lapp/maidensoul/watch/Main$1;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebMessagePort;->setWebMessageCallback(Landroid/webkit/WebMessagePort$WebMessageCallback;)V

    .line 112
    new-instance v0, Lapp/maidensoul/watch/Main$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lapp/maidensoul/watch/Main$1$$ExternalSyntheticLambda0;-><init>(Landroid/webkit/WebView;[Landroid/webkit/WebMessagePort;)V

    const-string p2, "window.addEventListener(\'message\',function receive(e){if(e.data===\'kino-native\'&&e.ports.length&&(!e.source||e.source===window)){window.kinoPort=e.ports[0];window.dispatchEvent(new Event(\'kino-ready\'));window.removeEventListener(\'message\',receive)}})"

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 113
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 4

    iget-object p2, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-static {p2}, Lapp/maidensoul/watch/Projection;->cancel(Lapp/maidensoul/watch/Main;)V

    .line 85
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 8

    .line 115
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 116
    :cond_8
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-static {v1, p1}, Lapp/maidensoul/watch/Projection;->link(Lapp/maidensoul/watch/Main;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    return v1

    .line 117
    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "enter-pip"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3b

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->mini()V

    return v2

    .line 118
    :cond_3b
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v3, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "pip-settings"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7e

    :try_start_56
    iget-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.PICTURE_IN_PICTURE_SETTINGS"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "package:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {v3}, Lapp/maidensoul/watch/Main;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, p2}, Lapp/maidensoul/watch/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_7b} :catch_7c

    goto :goto_7d

    :catch_7c
    move-exception p1

    :goto_7d
    return v2

    .line 119
    :cond_7e
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    const-string v1, "q"

    invoke-virtual {p2, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v3, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "search-google?"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v3, ""

    if-eqz v1, :cond_c1

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.google.com/search?hl=ru&tbm=vid&q="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_b1

    move-object p2, v3

    :cond_b1
    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lapp/maidensoul/watch/Main;->browse(Ljava/lang/String;)V

    return v2

    .line 121
    :cond_c1
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v4, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "search-vk?"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f8

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://vkvideo.ru/?q="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_e8

    move-object p2, v3

    :cond_e8
    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lapp/maidensoul/watch/Main;->browse(Ljava/lang/String;)V

    return v2

    .line 122
    :cond_f8
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v4, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "search-yt?"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12f

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://m.youtube.com/results?x=00&search_query="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_11f

    move-object p2, v3

    :cond_11f
    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lapp/maidensoul/watch/Main;->browse(Ljava/lang/String;)V

    return v2

    .line 123
    :cond_12f
    new-instance p2, Ljava/lang/StringBuilder;

    sget-object v1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "pick-vk"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_152

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    const-string p2, "https://vkvideo.ru/"

    invoke-virtual {p1, p2}, Lapp/maidensoul/watch/Main;->browse(Ljava/lang/String;)V

    return v2

    .line 124
    :cond_152
    new-instance p2, Ljava/lang/StringBuilder;

    sget-object v1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "pick-youtube"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_175

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    const-string p2, "https://m.youtube.com/"

    invoke-virtual {p1, p2}, Lapp/maidensoul/watch/Main;->browse(Ljava/lang/String;)V

    return v2

    .line 125
    :cond_175
    iget-object p2, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {p2, p1}, Lapp/maidensoul/watch/Main;->service(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_183

    iget-object p2, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {p2, p1}, Lapp/maidensoul/watch/Main;->browse(Ljava/lang/String;)V

    return v2

    .line 126
    :cond_183
    sget-object p2, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1af

    const-string p2, "https://www.youtube.com/embed/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_194

    goto :goto_1af

    .line 127
    :cond_194
    const-string p2, "https://"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1ae

    :try_start_19c
    iget-object p2, p0, Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p2, v0}, Lapp/maidensoul/watch/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_1ac
    .catch Ljava/lang/Exception; {:try_start_19c .. :try_end_1ac} :catch_1ad

    goto :goto_1ae

    :catch_1ad
    move-exception p1

    .line 128
    :cond_1ae
    :goto_1ae
    return v2

    .line 126
    :cond_1af
    :goto_1af
    return v0
.end method
