.class Lapp/maidensoul/watch/Main$3;
.super Landroid/webkit/WebChromeClient;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/maidensoul/watch/Main;->chrome(Z)Landroid/webkit/WebChromeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/maidensoul/watch/Main;

.field private final synthetic val$mainView:Z


# direct methods
.method constructor <init>(Lapp/maidensoul/watch/Main;Z)V
    .registers 3

    .line 228
    iput-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iput-boolean p2, p0, Lapp/maidensoul/watch/Main$3;->val$mainView:Z

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onHideCustomView()V
    .registers 2

    .line 249
    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {v0}, Lapp/maidensoul/watch/Main;->hideCustom()V

    return-void
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .registers 4

    .line 231
    iget-boolean v0, p0, Lapp/maidensoul/watch/Main$3;->val$mainView:Z

    if-eqz v0, :cond_37

    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {v0, p1}, Lapp/maidensoul/watch/Main;->trustedMic(Landroid/webkit/PermissionRequest;)Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object v0, v0, Lapp/maidensoul/watch/Main;->microphone:Landroid/webkit/PermissionRequest;

    if-eqz v0, :cond_13

    goto :goto_37

    .line 232
    :cond_13
    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Lapp/maidensoul/watch/Main;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "android.webkit.resource.AUDIO_CAPTURE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_36

    .line 233
    :cond_27
    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iput-object p1, v0, Lapp/maidensoul/watch/Main;->microphone:Landroid/webkit/PermissionRequest;

    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x48

    invoke-virtual {p1, v0, v1}, Lapp/maidensoul/watch/Main;->requestPermissions([Ljava/lang/String;I)V

    .line 234
    :goto_36
    return-void

    .line 231
    :cond_37
    :goto_37
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    return-void
.end method

.method public onPermissionRequestCanceled(Landroid/webkit/PermissionRequest;)V
    .registers 3

    .line 229
    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object v0, v0, Lapp/maidensoul/watch/Main;->microphone:Landroid/webkit/PermissionRequest;

    if-ne v0, p1, :cond_b

    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    const/4 v0, 0x0

    iput-object v0, p1, Lapp/maidensoul/watch/Main;->microphone:Landroid/webkit/PermissionRequest;

    :cond_b
    return-void
.end method

.method public onShowCustomView(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .registers 5

    .line 244
    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object v0, v0, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    if-eqz v0, :cond_a

    invoke-interface {p2}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    return-void

    .line 245
    :cond_a
    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iput-object p1, v0, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    iget-object v0, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iput-object p2, v0, Lapp/maidensoul/watch/Main;->callback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    iget-object p2, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object p2, p2, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    const/high16 v0, -0x1000000

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 246
    iget-object p2, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Lapp/maidensoul/watch/Main;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x1706

    invoke-virtual {p1, p2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 248
    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->getAcceptTypes()[Ljava/lang/String;

    move-result-object v1

    .line 236
    iget-object p3, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object p3, p3, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    if-ne p1, p3, :cond_77

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_77

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    sget-object p3, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1d

    goto :goto_77

    .line 237
    :cond_1d
    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object p1, p1, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    const/4 p3, 0x0

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object p1, p1, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    invoke-interface {p1, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 238
    :cond_2b
    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iput-object p2, p1, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->autoPip()V

    .line 239
    :try_start_34
    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_52

    array-length v0, v1

    if-eqz v0, :cond_52

    const/4 v0, 0x0

    aget-object v1, v1, v0

    if-eqz v1, :cond_52

    const-string v0, "video/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :audio_picker_check

    const-string v0, "video/*"

    goto :goto_54

    :audio_picker_check
    const-string v0, "audio/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_52

    const-string v0, "audio/*"

    goto :goto_54

    :cond_52
    const-string v0, "image/*"

    :goto_54
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const/16 v0, 0x29

    invoke-virtual {p1, p2, v0}, Lapp/maidensoul/watch/Main;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_63} :catch_64

    goto :goto_75

    .line 240
    :catch_64
    move-exception p1

    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iget-object p1, p1, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    invoke-interface {p1, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    iput-object p3, p1, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    iget-object p1, p0, Lapp/maidensoul/watch/Main$3;->this$0:Lapp/maidensoul/watch/Main;

    invoke-virtual {p1}, Lapp/maidensoul/watch/Main;->autoPip()V

    .line 241
    :goto_75
    const/4 p1, 0x1

    return p1

    .line 236
    :cond_77
    :goto_77
    const/4 p1, 0x0

    return p1
.end method
