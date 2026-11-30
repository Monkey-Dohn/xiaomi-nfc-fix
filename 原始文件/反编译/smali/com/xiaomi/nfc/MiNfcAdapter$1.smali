.class Lcom/xiaomi/nfc/MiNfcAdapter$1;
.super Ljava/lang/Object;
.source "MiNfcAdapter.java"

# interfaces
.implements Landroid/se/omapi/SEService$OnConnectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/nfc/MiNfcAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 0

    .line 49
    return-void
.end method
