.class public final synthetic Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/maidensoul/watch/Main;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/maidensoul/watch/Main;Ljava/lang/String;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$0:Lapp/maidensoul/watch/Main;

    iput-object p2, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$0:Lapp/maidensoul/watch/Main;

    iget-object v1, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$2:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lapp/maidensoul/watch/Main$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lapp/maidensoul/watch/Main;->lambda$3$app-kinosfera-watchalt-Main(Ljava/lang/String;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method
