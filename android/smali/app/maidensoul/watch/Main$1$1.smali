.class Lapp/maidensoul/watch/Main$1$1;
.super Landroid/webkit/WebMessagePort$WebMessageCallback;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/maidensoul/watch/Main$1;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/maidensoul/watch/Main$1;


# direct methods
.method constructor <init>(Lapp/maidensoul/watch/Main$1;)V
    .registers 2

    .line 92
    iput-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    invoke-direct {p0}, Landroid/webkit/WebMessagePort$WebMessageCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessage(Landroid/webkit/WebMessagePort;Landroid/webkit/WebMessage;)V
    .registers 6

    .line 94
    invoke-virtual {p2}, Landroid/webkit/WebMessage;->getData()Ljava/lang/String;

    move-result-object p1

    .line 95
    if-nez p1, :cond_7

    return-void

    .line 96
    :cond_7
    const-string p2, "room:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5d

    .line 97
    const-string p2, "room:[0-9a-f]{24}:[0-9a-f]{24}:[0-9a-f]{48}"

    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5c

    iget-object p2, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p2}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p2

    iget-object p2, p2, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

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

    if-eqz p2, :cond_5c

    .line 98
    iget-object p2, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p2}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p2

    iput-object p1, p2, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->maintain()V

    .line 100
    :cond_5c
    return-void

    .line 102
    :cond_5d
    const-string p2, "room-exit"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6f

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->endRoom()V

    return-void

    .line 103
    :cond_6f
    const-string p2, "mic-on"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12a

    const-string v0, "mic-off"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    goto/16 :goto_12a

    .line 104
    :cond_81
    const-string p2, "pip"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_93

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->mini()V

    return-void

    .line 105
    :cond_93
    const-string p2, "settings"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_cb

    :try_start_9b
    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.PICTURE_IN_PICTURE_SETTINGS"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {v2}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object v2

    invoke-virtual {v2}, Lapp/maidensoul/watch/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, p2}, Lapp/maidensoul/watch/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_c8
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_c8} :catch_c9

    goto :goto_ca

    :catch_c9
    move-exception p1

    :goto_ca
    return-void

    .line 106
    :cond_cb
    const-string p2, "audio:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_e2

    iget-object p2, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p2}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p2

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lapp/maidensoul/watch/Main;->audioState(Ljava/lang/String;)V

    return-void

    .line 107
    :cond_e2
    const-string p2, "playing"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f3

    const-string v0, "paused"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f3

    return-void

    .line 108
    :cond_f3
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 109
    iget-object p2, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p2}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p2

    iget-boolean p2, p2, Lapp/maidensoul/watch/Main;->playing:Z

    if-eq p1, p2, :cond_129

    iget-object p2, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p2}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p2

    iput-boolean p1, p2, Lapp/maidensoul/watch/Main;->playing:Z

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    iget-boolean p1, p1, Lapp/maidensoul/watch/Main;->playing:Z

    if-nez p1, :cond_117

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    goto :goto_120

    :cond_117
    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->backgroundAudio()V

    :goto_120
    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->autoPip()V

    .line 110
    :cond_129
    return-void

    .line 103
    :cond_12a
    :goto_12a
    iget-object v0, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {v0}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object v0

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, v0, Lapp/maidensoul/watch/Main;->talking:Z

    iget-object p1, p0, Lapp/maidensoul/watch/Main$1$1;->this$1:Lapp/maidensoul/watch/Main$1;

    # getter for: Lapp/maidensoul/watch/Main$1;->this$0:Lapp/maidensoul/watch/Main;
    invoke-static {p1}, Lapp/maidensoul/watch/Main$1;->access$0(Lapp/maidensoul/watch/Main$1;)Lapp/maidensoul/watch/Main;

    move-result-object p1

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->maintain()V

    return-void
.end method
