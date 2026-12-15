.class Lapp/kinosfera/watchalt/Main$1$1;
.super Landroid/webkit/WebMessagePort$WebMessageCallback;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/kinosfera/watchalt/Main$1;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/kinosfera/watchalt/Main$1;


# direct methods
.method constructor <init>(Lapp/kinosfera/watchalt/Main$1;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-direct {p0}, Landroid/webkit/WebMessagePort$WebMessageCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessage(Landroid/webkit/WebMessagePort;Landroid/webkit/WebMessage;)V
    .locals 3

    .line 94
    invoke-virtual {p2}, Landroid/webkit/WebMessage;->getData()Ljava/lang/String;

    move-result-object p1

    .line 95
    if-nez p1, :cond_0

    return-void

    .line 96
    :cond_0
    const-string p2, "room:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 97
    const-string p2, "room:[0-9a-f]{24}:[0-9a-f]{24}:[0-9a-f]{48}"

    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p2}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p2

    iget-object p2, p2, Lapp/kinosfera/watchalt/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lapp/kinosfera/watchalt/Main;->site:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "?room="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 98
    iget-object p2, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p2}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p2

    iput-object p1, p2, Lapp/kinosfera/watchalt/Main;->roomKey:Ljava/lang/String;

    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/kinosfera/watchalt/Main;->maintain()V

    .line 100
    :cond_1
    return-void

    .line 102
    :cond_2
    const-string p2, "room-exit"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/kinosfera/watchalt/Main;->endRoom()V

    return-void

    .line 103
    :cond_3
    const-string p2, "mic-on"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "mic-off"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_2

    .line 104
    :cond_4
    const-string p2, "pip"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/kinosfera/watchalt/Main;->mini()V

    return-void

    .line 105
    :cond_5
    const-string p2, "settings"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    :try_start_0
    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.PICTURE_IN_PICTURE_SETTINGS"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {v2}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object v2

    invoke-virtual {v2}, Lapp/kinosfera/watchalt/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, p2}, Lapp/kinosfera/watchalt/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void

    .line 106
    :cond_6
    const-string p2, "audio:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    iget-object p2, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p2}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p2

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lapp/kinosfera/watchalt/Main;->audioState(Ljava/lang/String;)V

    return-void

    .line 107
    :cond_7
    const-string p2, "playing"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "paused"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 108
    :cond_8
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 109
    iget-object p2, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p2}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p2

    iget-boolean p2, p2, Lapp/kinosfera/watchalt/Main;->playing:Z

    if-eq p1, p2, :cond_a

    iget-object p2, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p2}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p2

    iput-boolean p1, p2, Lapp/kinosfera/watchalt/Main;->playing:Z

    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    iget-boolean p1, p1, Lapp/kinosfera/watchalt/Main;->playing:Z

    if-nez p1, :cond_9

    invoke-static {}, Lapp/kinosfera/watchalt/Main;->releaseAudio()V

    goto :goto_1

    :cond_9
    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/kinosfera/watchalt/Main;->backgroundAudio()V

    :goto_1
    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/kinosfera/watchalt/Main;->autoPip()V

    .line 110
    :cond_a
    return-void

    .line 103
    :cond_b
    :goto_2
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {v0}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object v0

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, v0, Lapp/kinosfera/watchalt/Main;->talking:Z

    iget-object p1, p0, Lapp/kinosfera/watchalt/Main$1$1;->this$1:Lapp/kinosfera/watchalt/Main$1;

    invoke-static {p1}, Lapp/kinosfera/watchalt/Main$1;->access$0(Lapp/kinosfera/watchalt/Main$1;)Lapp/kinosfera/watchalt/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/kinosfera/watchalt/Main;->maintain()V

    return-void
.end method
