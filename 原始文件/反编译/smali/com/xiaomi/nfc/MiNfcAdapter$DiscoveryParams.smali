.class public Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;
.super Ljava/lang/Object;
.source "MiNfcAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/nfc/MiNfcAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DiscoveryParams"
.end annotation


# instance fields
.field nfcMode:I

.field techMask:I


# direct methods
.method public constructor <init>(II)V
    .locals 0
    .param p1, "nfcMode"    # I
    .param p2, "techMask"    # I

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 459
    iput p1, p0, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;->nfcMode:I

    .line 460
    iput p2, p0, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;->techMask:I

    .line 461
    return-void
.end method


# virtual methods
.method public getTechMask()I
    .locals 1

    .line 464
    iget v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;->techMask:I

    return v0
.end method
