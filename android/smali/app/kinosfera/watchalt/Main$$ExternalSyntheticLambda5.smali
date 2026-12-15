.class public final synthetic Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/kinosfera/watchalt/Main;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lapp/kinosfera/watchalt/Main;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda5;->f$0:Lapp/kinosfera/watchalt/Main;

    iput-object p2, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda5;->f$2:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda5;->f$0:Lapp/kinosfera/watchalt/Main;

    iget-object v1, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/kinosfera/watchalt/Main$$ExternalSyntheticLambda5;->f$2:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v1, v2}, Lapp/kinosfera/watchalt/Main;->lambda$1$app-kinosfera-watchalt-Main(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    return-void
.end method
