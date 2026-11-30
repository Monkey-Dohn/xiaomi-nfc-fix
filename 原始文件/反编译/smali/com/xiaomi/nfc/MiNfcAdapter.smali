.class public final Lcom/xiaomi/nfc/MiNfcAdapter;
.super Ljava/lang/Object;
.source "MiNfcAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;,
        Lcom/xiaomi/nfc/MiNfcAdapter$SynchronousExecutor;
    }
.end annotation


# static fields
.field private static final ESE_TERMINAL:Ljava/lang/String; = "eSE1"

.field private static final TAG:Ljava/lang/String; = "MiNfcAdapter"


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mListener:Landroid/se/omapi/SEService$OnConnectedListener;

.field private mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Lcom/xiaomi/nfc/MiNfcAdapter$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/nfc/MiNfcAdapter$1;-><init>(Lcom/xiaomi/nfc/MiNfcAdapter;)V

    iput-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mListener:Landroid/se/omapi/SEService$OnConnectedListener;

    .line 53
    iput-object p1, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mContext:Landroid/content/Context;

    .line 54
    invoke-direct {p0}, Lcom/xiaomi/nfc/MiNfcAdapter;->getServiceInterface()Lcom/xiaomi/nfc/IMiNfcAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    .line 55
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    if-eqz v0, :cond_0

    .line 59
    return-void

    .line 56
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Doesn\'t support MI NFC APIs"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private attemptDeadServiceRecovery(Ljava/lang/Exception;)V
    .locals 3
    .param p1, "e"    # Ljava/lang/Exception;

    .line 441
    const-string v0, "Service dead - attempting to recover"

    const-string v1, "MiNfcAdapter"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 442
    invoke-direct {p0}, Lcom/xiaomi/nfc/MiNfcAdapter;->getServiceInterface()Lcom/xiaomi/nfc/IMiNfcAdapter;

    move-result-object v0

    .line 443
    .local v0, "miNfcAdapter":Lcom/xiaomi/nfc/IMiNfcAdapter;
    if-nez v0, :cond_0

    .line 444
    const-string v2, "could not retrieve MI NFC APIs during service recovery"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    return-void

    .line 447
    :cond_0
    iput-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    .line 448
    return-void
.end method

.method private getServiceInterface()Lcom/xiaomi/nfc/IMiNfcAdapter;
    .locals 2

    .line 32
    const-string v0, "mi_nfc"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 33
    .local v0, "b":Landroid/os/IBinder;
    if-nez v0, :cond_0

    .line 34
    const/4 v1, 0x0

    return-object v1

    .line 37
    :cond_0
    invoke-static {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->asInterface(Landroid/os/IBinder;)Lcom/xiaomi/nfc/IMiNfcAdapter;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public activateSeInterface()I
    .locals 2

    .line 369
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->activateSeInterface()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 370
    :catch_0
    move-exception v0

    .line 371
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 372
    const/4 v1, -0x1

    return v1
.end method

.method public cancelMtaIntent()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 294
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->cancelMtaIntent()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 297
    goto :goto_0

    .line 295
    :catch_0
    move-exception v0

    .line 296
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 298
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public cancelWaitTransmit()V
    .locals 1

    .line 277
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->cancelWaitTransmit()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    goto :goto_0

    .line 278
    :catch_0
    move-exception v0

    .line 279
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 281
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public deactivateSeInterface()I
    .locals 2

    .line 378
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->deactivateSeInterface()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 379
    :catch_0
    move-exception v0

    .line 380
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 381
    const/4 v1, -0x1

    return v1
.end method

.method public deleteLocalUrl()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 269
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->deleteLocalUrl()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 272
    goto :goto_0

    .line 270
    :catch_0
    move-exception v0

    .line 271
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 273
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public disableCardOnly()V
    .locals 1

    .line 430
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->disableCardOnly()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 433
    goto :goto_0

    .line 431
    :catch_0
    move-exception v0

    .line 432
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 434
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public disableReaderOnly()Z
    .locals 2

    .line 412
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->disableReaderOnly()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 413
    :catch_0
    move-exception v0

    .line 414
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 415
    const/4 v1, 0x0

    return v1
.end method

.method public enableCardOnly()Z
    .locals 2

    .line 421
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->enableCardOnly()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 422
    :catch_0
    move-exception v0

    .line 423
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 424
    const/4 v1, 0x0

    return v1
.end method

.method public enableReaderOnly()Z
    .locals 2

    .line 403
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->enableReaderOnly()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 404
    :catch_0
    move-exception v0

    .line 405
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 406
    const/4 v1, 0x0

    return v1
.end method

.method public extSmartcardApi(I)I
    .locals 2
    .param p1, "property"    # I

    .line 187
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->extSmartcardApi(I)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 188
    :catch_0
    move-exception v0

    .line 189
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 190
    const/4 v1, -0x1

    return v1
.end method

.method public getChipId()Ljava/lang/String;
    .locals 2

    .line 140
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getChipId()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 141
    :catch_0
    move-exception v0

    .line 142
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 143
    const-string v1, ""

    return-object v1
.end method

.method public getChipName()Ljava/lang/String;
    .locals 3

    .line 148
    const-string v0, ""

    .line 149
    .local v0, "chipName":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/xiaomi/nfc/MiNfcAdapter;->getChipId()Ljava/lang/String;

    move-result-object v1

    .line 151
    .local v1, "chip_id":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v2, "0xa4"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :sswitch_1
    const-string v2, "0xa3"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    :sswitch_2
    const-string v2, "0x51"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto :goto_1

    :sswitch_3
    const-string v2, "0x41"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_1

    :goto_0
    const/4 v2, -0x1

    :goto_1
    packed-switch v2, :pswitch_data_0

    .line 170
    move-object v0, v1

    goto :goto_2

    .line 166
    :pswitch_0
    const-string v0, "NXP-PN80T"

    .line 167
    goto :goto_2

    .line 160
    :pswitch_1
    const-string v0, "NXP-PN553"

    .line 161
    goto :goto_2

    .line 154
    :pswitch_2
    const-string v0, "NXP-SN100T"

    .line 155
    nop

    .line 173
    :goto_2
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x179ac5 -> :sswitch_3
        0x179ae4 -> :sswitch_2
        0x17a03a -> :sswitch_1
        0x17a03b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getCustomRFConfig()I
    .locals 2

    .line 225
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getCustomRFConfig()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 226
    :catch_0
    move-exception v0

    .line 227
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 228
    const/4 v1, -0x1

    return v1
.end method

.method public getDiscoveryTech(I)Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;
    .locals 3
    .param p1, "nfcMode"    # I

    .line 111
    and-int/lit8 v0, p1, 0x3

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 112
    const-string v0, "MiNfcAdapter"

    const-string v2, "incorrect nfcMode!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    return-object v1

    .line 116
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getDiscoveryTech(I)I

    move-result v0

    .line 117
    .local v0, "techMask":I
    new-instance v2, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;

    invoke-direct {v2, p1, v0}, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;-><init>(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 118
    .end local v0    # "techMask":I
    :catch_0
    move-exception v0

    .line 119
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 120
    return-object v1
.end method

.method public getFeatureVersion(Ljava/lang/String;)I
    .locals 2
    .param p1, "featureID"    # Ljava/lang/String;

    .line 207
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getFeatureVersion(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 208
    :catch_0
    move-exception v0

    .line 209
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 210
    const/4 v1, -0x1

    return v1
.end method

.method public getFwVersion()Ljava/lang/String;
    .locals 2

    .line 178
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getFwVersion()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 179
    :catch_0
    move-exception v0

    .line 180
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 181
    const/4 v1, 0x0

    return-object v1
.end method

.method public getNfccDieid()[B
    .locals 3

    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getNfccDieid()[B

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 82
    :catch_0
    move-exception v0

    .line 83
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 84
    const/4 v1, 0x1

    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte v2, v1, v2

    return-object v1
.end method

.method public getSeRouting()I
    .locals 2

    .line 63
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getSeRouting()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 64
    :catch_0
    move-exception v0

    .line 65
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 66
    const/4 v1, -0x1

    return v1
.end method

.method public getSpiSignedPK()Ljava/lang/String;
    .locals 18

    .line 301
    move-object/from16 v1, p0

    const/16 v0, 0xe

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    move-object v2, v0

    .line 304
    .local v2, "aid":[B
    const-string v3, ""

    .line 305
    .local v3, "key":Ljava/lang/String;
    const/4 v4, 0x0

    .line 306
    .local v4, "getKeyRsp":[B
    const-string v5, ""

    .line 307
    .local v5, "readerName":Ljava/lang/String;
    const/4 v6, 0x0

    .line 308
    .local v6, "reader":Landroid/se/omapi/Reader;
    const/4 v7, 0x0

    .line 309
    .local v7, "session":Landroid/se/omapi/Session;
    const/4 v8, 0x0

    .line 311
    .local v8, "channel":Landroid/se/omapi/Channel;
    new-instance v0, Landroid/se/omapi/SEService;

    iget-object v9, v1, Lcom/xiaomi/nfc/MiNfcAdapter;->mContext:Landroid/content/Context;

    new-instance v10, Lcom/xiaomi/nfc/MiNfcAdapter$SynchronousExecutor;

    invoke-direct {v10, v1}, Lcom/xiaomi/nfc/MiNfcAdapter$SynchronousExecutor;-><init>(Lcom/xiaomi/nfc/MiNfcAdapter;)V

    iget-object v11, v1, Lcom/xiaomi/nfc/MiNfcAdapter;->mListener:Landroid/se/omapi/SEService$OnConnectedListener;

    invoke-direct {v0, v9, v10, v11}, Landroid/se/omapi/SEService;-><init>(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/se/omapi/SEService$OnConnectedListener;)V

    move-object v9, v0

    .line 313
    .local v9, "seService":Landroid/se/omapi/SEService;
    const/16 v0, 0xa

    .line 314
    .local v0, "waitCount":I
    :goto_0
    add-int/lit8 v10, v0, -0x1

    .end local v0    # "waitCount":I
    .local v10, "waitCount":I
    const-string v11, "MiNfcAdapter"

    if-lez v0, :cond_1

    .line 315
    invoke-virtual {v9}, Landroid/se/omapi/SEService;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    goto :goto_3

    .line 319
    :cond_0
    const-wide/16 v12, 0x14

    :try_start_0
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    :goto_1
    goto :goto_2

    .line 323
    :catch_0
    move-exception v0

    .line 324
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/Exception;
    goto :goto_1

    .line 320
    :catch_1
    move-exception v0

    .line 321
    .local v0, "e":Ljava/lang/InterruptedException;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "e:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Thread;->interrupt()V

    .end local v0    # "e":Ljava/lang/InterruptedException;
    goto :goto_1

    .line 314
    :goto_2
    move v0, v10

    goto :goto_0

    .line 328
    :cond_1
    :goto_3
    invoke-virtual {v9}, Landroid/se/omapi/SEService;->isConnected()Z

    move-result v0

    if-nez v0, :cond_2

    .line 329
    const-string v0, "SEService is not Connected!"

    invoke-static {v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    return-object v3

    .line 334
    :cond_2
    :try_start_1
    invoke-virtual {v9}, Landroid/se/omapi/SEService;->getReaders()[Landroid/se/omapi/Reader;

    move-result-object v0

    .line 335
    .local v0, "readers":[Landroid/se/omapi/Reader;
    array-length v12, v0

    const/4 v14, 0x0

    :goto_4
    if-ge v14, v12, :cond_4

    aget-object v15, v0, v14

    .line 336
    .local v15, "r":Landroid/se/omapi/Reader;
    invoke-virtual {v15}, Landroid/se/omapi/Reader;->getName()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v5, v16

    .line 337
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v0

    .end local v0    # "readers":[Landroid/se/omapi/Reader;
    .local v17, "readers":[Landroid/se/omapi/Reader;
    const-string v0, "ReaderName: "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    const-string v0, "eSE1"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 339
    move-object v0, v15

    .line 340
    .end local v6    # "reader":Landroid/se/omapi/Reader;
    .local v0, "reader":Landroid/se/omapi/Reader;
    move-object v6, v0

    goto :goto_5

    .line 335
    .end local v0    # "reader":Landroid/se/omapi/Reader;
    .end local v15    # "r":Landroid/se/omapi/Reader;
    .restart local v6    # "reader":Landroid/se/omapi/Reader;
    :cond_3
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, v17

    goto :goto_4

    .end local v17    # "readers":[Landroid/se/omapi/Reader;
    .local v0, "readers":[Landroid/se/omapi/Reader;
    :cond_4
    move-object/from16 v17, v0

    .line 343
    .end local v0    # "readers":[Landroid/se/omapi/Reader;
    .restart local v17    # "readers":[Landroid/se/omapi/Reader;
    :goto_5
    if-eqz v6, :cond_5

    .line 344
    invoke-virtual {v6}, Landroid/se/omapi/Reader;->openSession()Landroid/se/omapi/Session;

    move-result-object v0

    move-object v7, v0

    .line 346
    :cond_5
    if-eqz v7, :cond_6

    .line 347
    invoke-virtual {v7, v2}, Landroid/se/omapi/Session;->openLogicalChannel([B)Landroid/se/omapi/Channel;

    move-result-object v0

    move-object v8, v0

    .line 349
    :cond_6
    if-eqz v8, :cond_7

    .line 350
    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-virtual {v8, v0}, Landroid/se/omapi/Channel;->transmit([B)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v4, v0

    goto :goto_6

    .line 355
    .end local v17    # "readers":[Landroid/se/omapi/Reader;
    :catchall_0
    move-exception v0

    goto :goto_7

    .line 352
    :catch_2
    move-exception v0

    .line 353
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 355
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_7
    :goto_6
    invoke-virtual {v7}, Landroid/se/omapi/Session;->close()V

    .line 356
    invoke-virtual {v8}, Landroid/se/omapi/Channel;->close()V

    .line 357
    invoke-virtual {v9}, Landroid/se/omapi/SEService;->shutdown()V

    .line 358
    nop

    .line 360
    if-eqz v4, :cond_8

    .line 361
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/lang/String;-><init>([B)V

    move-object v3, v0

    .line 363
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Signed key: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    return-object v3

    .line 355
    :goto_7
    invoke-virtual {v7}, Landroid/se/omapi/Session;->close()V

    .line 356
    invoke-virtual {v8}, Landroid/se/omapi/Channel;->close()V

    .line 357
    invoke-virtual {v9}, Landroid/se/omapi/SEService;->shutdown()V

    .line 358
    throw v0

    :array_0
    .array-data 1
        0x67t
        0x65t
        0x74t
        0x53t
        0x70t
        0x69t
        0x53t
        0x69t
        0x67t
        0x6et
        0x65t
        0x64t
        0x50t
        0x4bt
    .end array-data
.end method

.method public getVersion()I
    .locals 2

    .line 197
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->getVersion()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 198
    :catch_0
    move-exception v0

    .line 199
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 200
    const/4 v1, -0x1

    return v1
.end method

.method public saveCustomRFConfigResult([BI)V
    .locals 1
    .param p1, "aid"    # [B
    .param p2, "cusRfIndex"    # I

    .line 234
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1, p2}, Lcom/xiaomi/nfc/IMiNfcAdapter;->saveCustomRFConfigResult([BI)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 237
    goto :goto_0

    .line 235
    :catch_0
    move-exception v0

    .line 236
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 238
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public saveLocalUrl(Ljava/lang/String;)Z
    .locals 2
    .param p1, "localUrl"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 260
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->saveLocalUrl(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 261
    :catch_0
    move-exception v0

    .line 262
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 263
    const/4 v1, 0x0

    return v1
.end method

.method public setConfig(Ljava/lang/String;)I
    .locals 2
    .param p1, "aid"    # Ljava/lang/String;

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->setConfig(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 104
    :catch_0
    move-exception v0

    .line 105
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 106
    const/16 v1, 0xff

    return v1
.end method

.method public setCustomRFConfig([B)Z
    .locals 2
    .param p1, "aid"    # [B

    .line 242
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->setCustomRFConfig([B)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 243
    :catch_0
    move-exception v0

    .line 244
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 245
    const/4 v1, 0x0

    return v1
.end method

.method public setCustomRFConfig([BI)Z
    .locals 2
    .param p1, "aid"    # [B
    .param p2, "cusRfIndex"    # I

    .line 216
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1, p2}, Lcom/xiaomi/nfc/IMiNfcAdapter;->setCustomRFConfigByIndex([BI)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 217
    :catch_0
    move-exception v0

    .line 218
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 219
    const/4 v1, 0x0

    return v1
.end method

.method public setDiscoveryTech(Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;)Z
    .locals 4
    .param p1, "dp"    # Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;

    .line 125
    iget v0, p1, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;->nfcMode:I

    and-int/lit8 v0, v0, 0x3

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 126
    const-string v0, "MiNfcAdapter"

    const-string v2, "incorrect nfcMode!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    return v1

    .line 130
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    iget v2, p1, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;->nfcMode:I

    iget v3, p1, Lcom/xiaomi/nfc/MiNfcAdapter$DiscoveryParams;->techMask:I

    invoke-interface {v0, v2, v3}, Lcom/xiaomi/nfc/IMiNfcAdapter;->setDiscoveryTech(II)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    nop

    .line 135
    const/4 v0, 0x1

    return v0

    .line 131
    :catch_0
    move-exception v0

    .line 132
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 133
    return v1
.end method

.method public setSeRouting(I)Z
    .locals 2
    .param p1, "seID"    # I

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->setSeRouting(I)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 73
    :catch_0
    move-exception v0

    .line 74
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 75
    const/4 v1, 0x0

    return v1
.end method

.method public startMtaIntent(I)Z
    .locals 2
    .param p1, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 285
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->startMtaIntent(I)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 286
    :catch_0
    move-exception v0

    .line 287
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 288
    const/4 v1, 0x0

    return v1
.end method

.method public startPoll()V
    .locals 1

    .line 395
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0}, Lcom/xiaomi/nfc/IMiNfcAdapter;->startPoll()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 398
    goto :goto_0

    .line 396
    :catch_0
    move-exception v0

    .line 397
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 399
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public startWaitTransmit(Ljava/lang/String;II)Z
    .locals 2
    .param p1, "localUrl"    # Ljava/lang/String;
    .param p2, "timeout"    # I
    .param p3, "targetType"    # I

    .line 251
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1, p2, p3}, Lcom/xiaomi/nfc/IMiNfcAdapter;->startWaitTransmit(Ljava/lang/String;II)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 252
    :catch_0
    move-exception v0

    .line 253
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 254
    const/4 v1, 0x0

    return v1
.end method

.method public stopPoll(I)V
    .locals 1
    .param p1, "mode"    # I

    .line 387
    :try_start_0
    iget-object v0, p0, Lcom/xiaomi/nfc/MiNfcAdapter;->mMiNfcAdapter:Lcom/xiaomi/nfc/IMiNfcAdapter;

    invoke-interface {v0, p1}, Lcom/xiaomi/nfc/IMiNfcAdapter;->stopPoll(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 390
    goto :goto_0

    .line 388
    :catch_0
    move-exception v0

    .line 389
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Lcom/xiaomi/nfc/MiNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 391
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method
