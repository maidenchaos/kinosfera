.class public final Lapp/maidensoul/watch/Main;
.super Landroid/app/Activity;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/maidensoul/watch/Main$RoomService;
    }
.end annotation


# static fields
.field static audio:Landroid/media/MediaPlayer; = null

.field static final defaultSite:Ljava/lang/String; = "https://kino-access-production.up.railway.app/"

.field static final entry:Ljava/lang/String; = "https://maidenchaos.github.io/kinosfera/"

.field static final publicKey:Ljava/lang/String; = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAvTmIV6Fdy9bxAoDhI2AnsmmQ4BBBscjLtwUaxzFy0Wh5RGrJq6Ous3oEyCd0plHSwB6Wd1WWnnJofSFTRDnXm2+9Whd00OQPjo+QafuBbKz4mhrQspr1SMq9R55X+ZYyXHyT4WF97g8y6L95iqYDRMRijNLYCzWrt/DCTe/kNCpoZtJa1ObVuL+NXBw7taxEP8XRegyxDAy+ToNYMsElym/rXBCIp1LbNVRmNvBQr3U533bUxG9DNpSvp1qlbdnot0ZHy2WnJVFQi1iT11OFYfbEH1qlEWKvhjaI7XrDljScL/u+OV79eUZSUxz3hTlIZm1P3u6gUGUxdsywKmQA3QIDAQAB"

.field static volatile site:Ljava/lang/String;


# instance fields
.field base:J

.field callback:Landroid/webkit/WebChromeClient$CustomViewCallback;

.field custom:Landroid/view/View;

.field entering:Z

.field images:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field loaded:Z

.field microphone:Landroid/webkit/PermissionRequest;

.field page:Landroid/webkit/WebView;

.field panel:Landroid/widget/LinearLayout;

.field playing:Z

.field popup:Landroid/webkit/WebView;

.field port:Landroid/webkit/WebMessagePort;

.field roomKey:Ljava/lang/String;

.field stamp:J

.field stopped:Z

.field talking:Z

.field url:Ljava/lang/String;

.field volume:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    const-string v0, "https://kino-access-production.up.railway.app/"

    sput-object v0, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    .line 252
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 253
    const-string v0, ""

    iput-object v0, p0, Lapp/maidensoul/watch/Main;->url:Ljava/lang/String;

    .line 8
    return-void
.end method

.method static releaseAudio()V
    .registers 1

    .line 257
    sget-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_c

    sget-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    sput-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    .line 258
    :cond_c
    return-void
.end method

.method static validate(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 16
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 17
    const-string p0, "server"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 18
    const-string v2, "https://[a-z0-9.-]+/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_15

    return-object v0

    .line 19
    :cond_15
    const-string v2, "SHA256withRSA"

    invoke-static {v2}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v2

    .line 20
    const-string v3, "RSA"

    invoke-static {v3}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v3

    new-instance v4, Ljava/security/spec/X509EncodedKeySpec;

    const-string v5, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAvTmIV6Fdy9bxAoDhI2AnsmmQ4BBBscjLtwUaxzFy0Wh5RGrJq6Ous3oEyCd0plHSwB6Wd1WWnnJofSFTRDnXm2+9Whd00OQPjo+QafuBbKz4mhrQspr1SMq9R55X+ZYyXHyT4WF97g8y6L95iqYDRMRijNLYCzWrt/DCTe/kNCpoZtJa1ObVuL+NXBw7taxEP8XRegyxDAy+ToNYMsElym/rXBCIp1LbNVRmNvBQr3U533bUxG9DNpSvp1qlbdnot0ZHy2WnJVFQi1iT11OFYfbEH1qlEWKvhjaI7XrDljScL/u+OV79eUZSUxz3hTlIZm1P3u6gUGUxdsywKmQA3QIDAQAB"

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {v3, v4}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 21
    const-string v3, "UTF-8"

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/security/Signature;->update([B)V

    .line 22
    const-string v3, "signature"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/security/Signature;->verify([B)Z

    move-result v1
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4b} :catch_4e

    if-eqz v1, :cond_4f

    return-object p0

    .line 23
    :catch_4e
    move-exception p0

    .line 24
    :cond_4f
    return-object v0
.end method


# virtual methods
.method audioState(Ljava/lang/String;)V
    .registers 12

    .line 261
    const-string v0, ""

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 262
    const-string p1, "url"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 263
    const-string v2, "https://"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_16

    move-object p1, v0

    .line 264
    :cond_16
    const-string v2, "ms"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 265
    const-string v6, "volume"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v1, v6

    iput v1, p0, Lapp/maidensoul/watch/Main;->volume:F

    .line 266
    iget-object v1, p0, Lapp/maidensoul/watch/Main;->url:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    iget-wide v6, p0, Lapp/maidensoul/watch/Main;->base:J

    sub-long v6, v2, v6

    iget-wide v8, p0, Lapp/maidensoul/watch/Main;->stamp:J

    sub-long v8, v4, v8

    sub-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide/16 v8, 0x5dc

    cmp-long v1, v6, v8

    if-gtz v1, :cond_4b

    iget v1, p0, Lapp/maidensoul/watch/Main;->volume:F

    const/4 v6, 0x0

    cmpg-float v1, v1, v6

    if-gtz v1, :cond_4e

    :cond_4b
    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    .line 267
    :cond_4e
    iput-wide v2, p0, Lapp/maidensoul/watch/Main;->base:J

    iput-wide v4, p0, Lapp/maidensoul/watch/Main;->stamp:J

    iput-object p1, p0, Lapp/maidensoul/watch/Main;->url:Ljava/lang/String;

    .line 268
    sget-object p1, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_61

    sget-object p1, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    iget v1, p0, Lapp/maidensoul/watch/Main;->volume:F

    iget v2, p0, Lapp/maidensoul/watch/Main;->volume:F

    invoke-virtual {p1, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 269
    :cond_61
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->backgroundAudio()V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_64} :catch_65

    .line 270
    goto :goto_6b

    :catch_65
    move-exception p1

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    iput-object v0, p0, Lapp/maidensoul/watch/Main;->url:Ljava/lang/String;

    .line 271
    :goto_6b
    return-void
.end method

.method autoPip()V
    .registers 3

    .line 305
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1b

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.picture_in_picture"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 306
    :try_start_12
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->params()Landroid/app/PictureInPictureParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->setPictureInPictureParams(Landroid/app/PictureInPictureParams;)V
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_19} :catch_1a

    goto :goto_1b

    :catch_1a
    move-exception v0

    .line 307
    :cond_1b
    :goto_1b
    return-void
.end method

.method backgroundAudio()V
    .registers 3

    .line 273
    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->stopped:Z

    if-eqz v0, :cond_51

    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->playing:Z

    if-eqz v0, :cond_51

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    if-eqz v0, :cond_51

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_51

    iget v0, p0, Lapp/maidensoul/watch/Main;->volume:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_51

    sget-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_20

    goto :goto_51

    .line 275
    :cond_20
    :try_start_20
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 276
    sput-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    .line 277
    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 278
    new-instance v1, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda7;-><init>(Lapp/maidensoul/watch/Main;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 279
    new-instance v1, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda8;-><init>(Lapp/maidensoul/watch/Main;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 280
    new-instance v1, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda9;-><init>(Lapp/maidensoul/watch/Main;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 293
    iget-object v1, p0, Lapp/maidensoul/watch/Main;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_4b} :catch_4c

    .line 294
    goto :goto_50

    :catch_4c
    move-exception v0

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    .line 295
    :goto_50
    return-void

    .line 273
    :cond_51
    :goto_51
    return-void
.end method

.method browse(Ljava/lang/String;)V
    .registers 10

    .line 172
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    if-eqz v0, :cond_5

    return-void

    .line 173
    :cond_5
    const-string v0, "https://m.youtube.com/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_21

    const-string v0, "https://vkvideo.ru/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "https://www.google.com/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    move v0, v2

    goto :goto_22

    :cond_21
    move v0, v1

    .line 174
    :goto_22
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    const v4, -0xebebe4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 175
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u00d7    "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "    \u00b7    \u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextColor(I)V

    const v5, -0xefeff0

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setBackgroundColor(I)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    new-instance v5, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda3;-><init>(Lapp/maidensoul/watch/Main;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    iget-object v5, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/webkit/WebView;

    invoke-direct {v3, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    iget-object v3, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    invoke-virtual {p0, v2}, Lapp/maidensoul/watch/Main;->chrome(Z)Landroid/webkit/WebChromeClient;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->autoPip()V

    iget-object v3, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    iget-object v3, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v5}, Lapp/maidensoul/watch/Main;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    iget-object v3, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v3, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 179
    iget-object v1, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    new-instance v2, Lapp/maidensoul/watch/Main$2;

    invoke-direct {v2, p0, v0}, Lapp/maidensoul/watch/Main$2;-><init>(Lapp/maidensoul/watch/Main;Z)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 192
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 193
    return-void
.end method

.method chrome(Z)Landroid/webkit/WebChromeClient;
    .registers 3

    .line 228
    new-instance v0, Lapp/maidensoul/watch/Main$3;

    invoke-direct {v0, p0, p1}, Lapp/maidensoul/watch/Main$3;-><init>(Lapp/maidensoul/watch/Main;Z)V

    return-object v0
.end method

.method closeBrowser()V
    .registers 3

    .line 168
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 169
    :cond_5
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->autoPip()V

    .line 170
    return-void
.end method

.method endRoom()V
    .registers 3

    .line 335
    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    const-string v0, ""

    iput-object v0, p0, Lapp/maidensoul/watch/Main;->url:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->playing:Z

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->autoPip()V

    const/4 v1, 0x0

    iput-object v1, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->talking:Z

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/maidensoul/watch/Main$RoomService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method event(Ljava/lang/String;)V
    .registers 5

    .line 296
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.dispatchEvent(new Event(\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\'))"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method hideCustom()V
    .registers 4

    .line 201
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 202
    :cond_5
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    .line 203
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 204
    iget-object v1, p0, Lapp/maidensoul/watch/Main;->callback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    if-eqz v1, :cond_2c

    iget-object v1, p0, Lapp/maidensoul/watch/Main;->callback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    iput-object v0, p0, Lapp/maidensoul/watch/Main;->callback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    invoke-interface {v1}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    .line 205
    :cond_2c
    return-void
.end method

.method synthetic lambda$0$app-kinosfera-watchalt-Main(Ljava/lang/String;)V
    .registers 2

    .line 37
    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->startAt(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$1$app-kinosfera-watchalt-Main(Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .registers 11

    .line 39
    nop

    .line 41
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://kino-access-production.up.railway.app/"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_f} :catch_96
    .catchall {:try_start_2 .. :try_end_f} :catchall_87

    .line 42
    const/4 v2, 0x0

    :try_start_10
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v3, 0x1068

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 43
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_22} :catch_84
    .catchall {:try_start_10 .. :try_end_22} :catchall_81

    const/16 v4, 0xc8

    if-eq v3, v4, :cond_34

    .line 55
    if-eqz v1, :cond_2b

    :goto_28
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 56
    :cond_2b
    new-instance p2, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;-><init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lapp/maidensoul/watch/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 43
    return-void

    .line 44
    :cond_34
    :try_start_34
    const-string v2, "https://kino-access-production.up.railway.app/"

    sput-object v2, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_77

    .line 45
    goto :goto_28

    nop

    :try_start_3a
    new-array v5, v4, [B

    .line 46
    move v6, v2

    :goto_3d
    if-ge v6, v4, :cond_4a

    rsub-int v7, v6, 0x800

    invoke-virtual {v3, v5, v6, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    if-gtz v7, :cond_48

    goto :goto_4a

    :cond_48
    add-int/2addr v6, v7

    goto :goto_3d

    .line 47
    :cond_4a
    :goto_4a
    new-instance v4, Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-direct {v4, v5, v2, v6, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v4}, Lapp/maidensoul/watch/Main;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 48
    if-eqz v2, :cond_5f

    new-instance v5, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v2, p2, v4}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;-><init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lapp/maidensoul/watch/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_5f
    .catchall {:try_start_3a .. :try_end_5f} :catchall_6f

    .line 53
    :cond_5f
    if-eqz v3, :cond_64

    :try_start_61
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_77

    .line 55
    :cond_64
    if-eqz v1, :cond_69

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 56
    :cond_69
    new-instance p2, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;-><init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;)V

    goto :goto_a1

    .line 53
    :catchall_6f
    move-exception p2

    move-object v0, p2

    if-eqz v3, :cond_76

    :try_start_73
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_76
    throw v0
    :try_end_77
    .catchall {:try_start_73 .. :try_end_77} :catchall_77

    :catchall_77
    move-exception p2

    if-eqz v0, :cond_80

    if-eq v0, p2, :cond_7f

    :try_start_7c
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7f
    move-object p2, v0

    :cond_80
    throw p2
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_81} :catch_84
    .catchall {:try_start_7c .. :try_end_81} :catchall_81

    .line 54
    :catchall_81
    move-exception p2

    move-object v0, v1

    goto :goto_88

    :catch_84
    move-exception p2

    move-object v0, v1

    goto :goto_97

    :catchall_87
    move-exception p2

    .line 55
    :goto_88
    if-eqz v0, :cond_8d

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 56
    :cond_8d
    new-instance v0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;-><init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 57
    throw p2

    .line 54
    :catch_96
    move-exception p2

    .line 55
    :goto_97
    if-eqz v0, :cond_9c

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 56
    :cond_9c
    new-instance p2, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda1;-><init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;)V

    :goto_a1
    invoke-virtual {p0, p2}, Lapp/maidensoul/watch/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 58
    return-void
.end method

.method synthetic lambda$2$app-kinosfera-watchalt-Main(Ljava/lang/String;)V
    .registers 2

    .line 56
    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->startAt(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$3$app-kinosfera-watchalt-Main(Ljava/lang/String;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 5

    .line 49
    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->loaded:Z

    if-nez v0, :cond_23

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_23

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_23

    sget-object v0, Lapp/maidensoul/watch/Main$RoomService;->active:Ljava/lang/String;

    if-nez v0, :cond_23

    .line 50
    sput-object p1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "manifest"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 52
    :cond_23
    return-void
.end method

.method synthetic lambda$4$app-kinosfera-watchalt-Main(Landroid/view/View;)V
    .registers 2

    .line 175
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->closeBrowser()V

    return-void
.end method

.method synthetic lambda$5$app-kinosfera-watchalt-Main(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 278
    sget-object p2, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    if-ne p2, p1, :cond_c

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    const-string p1, "kino-fallback"

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->event(Ljava/lang/String;)V

    :cond_c
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$6$app-kinosfera-watchalt-Main(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 279
    sget-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    if-ne v0, p1, :cond_c

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    const-string p1, "kino-ended"

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->event(Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method synthetic lambda$7$app-kinosfera-watchalt-Main(Landroid/media/MediaPlayer;)V
    .registers 6

    .line 281
    sget-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    if-eq v0, p1, :cond_5

    return-void

    .line 283
    :cond_5
    :try_start_5
    iget v0, p0, Lapp/maidensoul/watch/Main;->volume:F

    iget v1, p0, Lapp/maidensoul/watch/Main;->volume:F

    invoke-virtual {p1, v0, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 284
    new-instance v0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda6;-><init>(Lapp/maidensoul/watch/Main;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnSeekCompleteListener(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V

    .line 288
    iget-wide v0, p0, Lapp/maidensoul/watch/Main;->base:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v0, v2

    iget-wide v2, p0, Lapp/maidensoul/watch/Main;->stamp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 289
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_2f

    const/4 v2, 0x3

    invoke-virtual {p1, v0, v1, v2}, Landroid/media/MediaPlayer;->seekTo(JI)V

    goto :goto_38

    .line 290
    :cond_2f
    long-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_33} :catch_34

    .line 291
    goto :goto_38

    :catch_34
    move-exception p1

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    .line 292
    :goto_38
    return-void
.end method

.method synthetic lambda$8$app-kinosfera-watchalt-Main(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 285
    sget-object v0, Lapp/maidensoul/watch/Main;->audio:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_1c

    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->stopped:Z

    if-nez v0, :cond_9

    goto :goto_1c

    .line 286
    :cond_9
    :try_start_9
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    const-string p1, "kino-audio"

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->event(Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_11} :catch_12

    goto :goto_1b

    :catch_12
    move-exception p1

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    const-string p1, "kino-fallback"

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->event(Ljava/lang/String;)V

    .line 287
    :goto_1b
    return-void

    .line 285
    :cond_1c
    :goto_1c
    return-void
.end method

.method synthetic lambda$9$app-kinosfera-watchalt-Main()V
    .registers 2

    .line 312
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->entering:Z

    return-void
.end method

.method launch(Ljava/lang/String;)V
    .registers 6

    .line 60
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_12

    const-string p1, ""

    goto :goto_21

    :cond_12
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "?room="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_21
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method maintain()V
    .registers 4

    .line 331
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 332
    :cond_5
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/maidensoul/watch/Main$RoomService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "key"

    iget-object v2, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "talk"

    iget-boolean v2, p0, Lapp/maidensoul/watch/Main;->talking:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 333
    :try_start_1c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_26

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_2b

    :cond_26
    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_29} :catch_2a

    goto :goto_2b

    :catch_2a
    move-exception v0

    .line 334
    :goto_2b
    return-void
.end method

.method mini()V
    .registers 5

    .line 310
    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->entering:Z

    if-nez v0, :cond_41

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_41

    .line 311
    :cond_b
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_3b

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.picture_in_picture"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 312
    const/4 v0, 0x1

    :try_start_1e
    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->entering:Z

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->params()Landroid/app/PictureInPictureParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v1, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda0;-><init>(Lapp/maidensoul/watch/Main;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_36
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_36} :catch_37

    return-void

    :catch_37
    move-exception v0

    .line 313
    :cond_38
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->entering:Z

    .line 315
    :cond_3b
    const-string v0, "pipfailed"

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->event(Ljava/lang/String;)V

    .line 316
    return-void

    .line 310
    :cond_41
    :goto_41
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 208
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x72

    if-ne p1, v0, :cond_b

    invoke-static {p0, p2, p3}, Lapp/maidensoul/watch/Projection;->result(Lapp/maidensoul/watch/Main;ILandroid/content/Intent;)V

    return-void

    .line 209
    :cond_b
    const/16 v0, 0x29

    if-ne p1, v0, :cond_3f

    iget-object p1, p0, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_3f

    .line 210
    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_1e

    if-eqz p3, :cond_1e

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    goto :goto_1f

    :cond_1e
    move-object p1, v0

    .line 211
    :goto_1f
    iget-object p2, p0, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_36

    const-string p3, "content"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_36

    const/4 p3, 0x1

    new-array p3, p3, [Landroid/net/Uri;

    const/4 v1, 0x0

    aput-object p1, p3, v1

    goto :goto_37

    :cond_36
    move-object p3, v0

    :goto_37
    invoke-interface {p2, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 212
    iput-object v0, p0, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->autoPip()V

    .line 214
    :cond_3f
    return-void
.end method

.method public onBackPressed()V
    .registers 3

    .line 194
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->custom:Landroid/view/View;

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->hideCustom()V

    return-void

    :cond_8
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_1d

    :cond_1a
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->closeBrowser()V

    :goto_1d
    return-void

    :cond_1e
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    if-eqz v0, :cond_3f

    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->playing:Z

    if-eqz v0, :cond_3a

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_3a

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->mini()V

    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->entering:Z

    if-nez v0, :cond_39

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_3a

    :cond_39
    return-void

    :cond_3a
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->moveTaskToBack(Z)Z

    return-void

    :cond_3f
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_50

    :cond_4d
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_50
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 71
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    .line 72
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-lt v0, v1, :cond_17

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->setRendererPriorityPolicy(IZ)V

    .line 73
    :cond_17
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    const v1, -0xf3f3ee

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 74
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->setContentView(Landroid/view/View;)V

    .line 75
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 76
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " Kinosfera/22 MaidensoulAudioPicker/1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 78
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 79
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 80
    iget-object v3, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {p0, v1}, Lapp/maidensoul/watch/Main;->chrome(Z)Landroid/webkit/WebChromeClient;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 81
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 82
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v1, Lapp/maidensoul/watch/Main$1;

    invoke-direct {v1, p0}, Lapp/maidensoul/watch/Main$1;-><init>(Lapp/maidensoul/watch/Main;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 131
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->shared(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    .line 132
    if-nez p1, :cond_73

    const/4 v1, 0x0

    goto :goto_79

    :cond_73
    const-string v1, "room"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 133
    :goto_79
    if-nez v1, :cond_7d

    sget-object v1, Lapp/maidensoul/watch/Main$RoomService;->active:Ljava/lang/String;

    .line 134
    :cond_7d
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {p0, v2}, Lapp/maidensoul/watch/Main;->roomFrom(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v2

    .line 135
    if-eqz v2, :cond_8a

    if-nez p1, :cond_8a

    move-object v1, v2

    .line 136
    :cond_8a
    if-eqz v0, :cond_9c

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "?pick="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_97
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_ac

    :cond_9c
    if-eqz v1, :cond_aa

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "?room="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_97

    :cond_aa
    const-string p1, ""

    :goto_ac
    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->resolveSite(Ljava/lang/String;)V

    .line 137
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    invoke-static {p0}, Lapp/maidensoul/watch/Projection;->cancel(Lapp/maidensoul/watch/Main;)V

    .line 337
    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->endRoom()V

    .line 338
    :cond_f
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->port:Landroid/webkit/WebMessagePort;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->port:Landroid/webkit/WebMessagePort;

    invoke-virtual {v0}, Landroid/webkit/WebMessagePort;->close()V

    .line 339
    :cond_18
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 340
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 163
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->shared(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->sendVideo(Ljava/lang/String;)V

    .line 164
    :cond_c
    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->roomFrom(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    .line 165
    if-eqz p1, :cond_19

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    if-nez v0, :cond_19

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->launch(Ljava/lang/String;)V

    .line 166
    :cond_19
    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 195
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    .registers 5

    .line 319
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V

    .line 320
    const/4 p2, 0x0

    iput-boolean p2, p0, Lapp/maidensoul/watch/Main;->entering:Z

    .line 321
    iget-object p2, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "document.documentElement.classList.toggle(\'mini\',"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ");if("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")document.activeElement?.blur();window.dispatchEvent(new Event(\'kino-pip\'))"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 322
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 222
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 223
    const/16 p2, 0x48

    if-ne p1, p2, :cond_2b

    iget-object p1, p0, Lapp/maidensoul/watch/Main;->microphone:Landroid/webkit/PermissionRequest;

    if-eqz p1, :cond_2b

    .line 224
    iget-object p1, p0, Lapp/maidensoul/watch/Main;->microphone:Landroid/webkit/PermissionRequest;

    const/4 p2, 0x0

    iput-object p2, p0, Lapp/maidensoul/watch/Main;->microphone:Landroid/webkit/PermissionRequest;

    .line 225
    array-length p2, p3

    if-lez p2, :cond_28

    const/4 p2, 0x0

    aget p2, p3, p2

    if-nez p2, :cond_28

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->trustedMic(Landroid/webkit/PermissionRequest;)Z

    move-result p2

    if-eqz p2, :cond_28

    const-string p2, "android.webkit.resource.AUDIO_CAPTURE"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_2b

    :cond_28
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    .line 227
    :cond_2b
    :goto_2b
    return-void
.end method

.method protected onResume()V
    .registers 4

    .line 196
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->maintain()V

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    const-string v1, "window.dispatchEvent(new Event(\'kino-resume\'))"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 327
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 328
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->roomKey:Ljava/lang/String;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    const-string v1, "room"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    :cond_17
    return-void
.end method

.method protected onStart()V
    .registers 2

    .line 298
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->stopped:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->stopped:Z

    invoke-static {}, Lapp/maidensoul/watch/Main;->releaseAudio()V

    const-string v0, "kino-front"

    invoke-virtual {p0, v0}, Lapp/maidensoul/watch/Main;->event(Ljava/lang/String;)V

    :cond_12
    return-void
.end method

.method protected onStop()V
    .registers 2

    .line 297
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->stopped:Z

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->backgroundAudio()V

    return-void
.end method

.method protected onUserLeaveHint()V
    .registers 3

    .line 317
    invoke-super {p0}, Landroid/app/Activity;->onUserLeaveHint()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_18

    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->playing:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    if-nez v0, :cond_18

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->mini()V

    :cond_18
    return-void
.end method

.method params()Landroid/app/PictureInPictureParams;
    .registers 5

    .line 300
    new-instance v0, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v0}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    new-instance v1, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    .line 301
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_2e

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/PictureInPictureParams$Builder;->setSeamlessResizeEnabled(Z)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v2

    iget-boolean v3, p0, Lapp/maidensoul/watch/Main;->playing:Z

    if-eqz v3, :cond_2a

    iget-object v3, p0, Lapp/maidensoul/watch/Main;->popup:Landroid/webkit/WebView;

    if-nez v3, :cond_2a

    iget-object v3, p0, Lapp/maidensoul/watch/Main;->images:Landroid/webkit/ValueCallback;

    if-nez v3, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v1, 0x0

    :goto_2b
    invoke-virtual {v2, v1}, Landroid/app/PictureInPictureParams$Builder;->setAutoEnterEnabled(Z)Landroid/app/PictureInPictureParams$Builder;

    .line 302
    :cond_2e
    invoke-virtual {v0}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v0

    return-object v0
.end method

.method resolveSite(Ljava/lang/String;)V
    .registers 7

    .line 33
    const-string v0, "routing"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lapp/maidensoul/watch/Main;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 34
    const-string v1, "manifest"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/maidensoul/watch/Main;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 35
    sget-object v2, Lapp/maidensoul/watch/Main$RoomService;->active:Ljava/lang/String;

    if-eqz v2, :cond_1b

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->startAt(Ljava/lang/String;)V

    return-void

    .line 36
    :cond_1b
    if-eqz v1, :cond_1e

    goto :goto_20

    :cond_1e
    const-string v1, "https://kinosfera.maidenchaos.workers.dev/"

    :goto_20
    sput-object v1, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    .line 37
    iget-object v1, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v2, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda4;-><init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;)V

    const-wide/16 v3, 0x238c

    invoke-virtual {v1, v2, v3, v4}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 38
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v0}, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda5;-><init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 58
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 59
    return-void
.end method

.method roomFrom(Landroid/content/Intent;)Ljava/lang/String;
    .registers 5

    .line 62
    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_50

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_14

    goto :goto_50

    .line 63
    :cond_14
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 64
    const-string v0, "https"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    const-string v0, "maidenchaos.github.io"

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    const-string v0, "/kinosfera/"

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_4f

    .line 65
    :cond_3d
    const-string v0, "room"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 66
    if-eqz p1, :cond_4e

    const-string v0, "[0-9a-f]{24}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e

    move-object v1, p1

    :cond_4e
    return-object v1

    .line 64
    :cond_4f
    :goto_4f
    return-object v1

    .line 62
    :cond_50
    :goto_50
    return-object v1
.end method

.method sendVideo(Ljava/lang/String;)V
    .registers 5

    .line 160
    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->closeBrowser()V

    .line 161
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.dispatchEvent(new CustomEvent(\'kino-pick\',{detail:\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\'}))"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 162
    return-void
.end method

.method service(Ljava/lang/String;)Z
    .registers 4

    .line 141
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 142
    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1c

    if-eqz v0, :cond_1c

    const-string p1, "(www[.])?(kinopoisk[.]ru|ivi[.]ru|okko[.]tv|wink[.]ru)"

    invoke-virtual {v0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 p1, 0x1

    return p1

    :cond_1c
    const/4 p1, 0x0

    return p1
.end method

.method shared(Landroid/content/Intent;)Ljava/lang/String;
    .registers 4

    .line 158
    const-string v0, "android.intent.action.SEND"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/maidensoul/watch/Main;->video(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    return-object p1
.end method

.method startAt(Ljava/lang/String;)V
    .registers 5

    .line 28
    iget-boolean v0, p0, Lapp/maidensoul/watch/Main;->loaded:Z

    if-nez v0, :cond_2d

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-virtual {p0}, Lapp/maidensoul/watch/Main;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2d

    .line 29
    :cond_11
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/maidensoul/watch/Main;->loaded:Z

    .line 30
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 31
    return-void

    .line 28
    :cond_2d
    :goto_2d
    return-void
.end method

.method trustedMic(Landroid/webkit/PermissionRequest;)Z
    .registers 7

    .line 217
    if-eqz p1, :cond_68

    sget-object v0, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getOrigin()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "/+$"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 218
    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_68

    iget-object v0, p0, Lapp/maidensoul/watch/Main;->page:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lapp/maidensoul/watch/Main;->site:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "?room="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 219
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const-string v0, "android.webkit.resource.AUDIO_CAPTURE"

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 217
    const/4 p1, 0x1

    return p1

    :cond_68
    const/4 p1, 0x0

    return p1
.end method

.method video(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 145
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 146
    :cond_4
    const-string v1, "https://(?:(?:m[.]|www[.])?youtube[.]com/(?:watch[?](?:[^# ]*&)?v=|shorts/|live/)|youtu[.]be/)([a-zA-Z0-9_-]{11})(?![a-zA-Z0-9_-])"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 147
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1a

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 148
    :cond_1a
    const-string v1, "https://(?:m[.]|www[.])?(?:vk[.]com|vk[.]ru|vkvideo[.]com|vkvideo[.]ru)/(?:[^ ]*?[?&]z=)?(?:video|clip)(-?[0-9]+_[0-9]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 149
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_3e

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "vk:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 150
    :cond_3e
    const-string v1, "https://(?:www[.])?rutube[.]ru/(?:video/|play/embed/)([a-f0-9]{32})"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 151
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_62

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ru:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 152
    :cond_62
    const-string v1, "https://(?:www[.])?(?:dailymotion[.]com/video/|dai[.]ly/)([a-zA-Z0-9]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 153
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_86

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "dm:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 154
    :cond_86
    const-string v1, "https://archive[.]org/(?:details|embed)/([a-zA-Z0-9_.-]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 155
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_aa

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ia:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 156
    :cond_aa
    return-object v0
.end method
