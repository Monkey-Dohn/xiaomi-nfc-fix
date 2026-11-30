.class Lcom/xiaomi/nfc/MiNfcAdapter$SynchronousExecutor;
.super Ljava/lang/Object;
.source "MiNfcAdapter.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/nfc/MiNfcAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SynchronousExecutor"
.end annotation


# direct methods
.method constructor <init>(Lcom/xiaomi/nfc/MiNfcAdapter;)V
    .locals 0
    .param p1, "this$0"    # Lcom/xiaomi/nfc/MiNfcAdapter;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 42
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 43
    return-void
.end method
