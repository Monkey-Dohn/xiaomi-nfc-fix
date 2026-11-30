.class public abstract Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;
.super Landroid/os/Binder;
.source "IMiNfcAdapter.java"

# interfaces
.implements Lcom/xiaomi/nfc/IMiNfcAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/xiaomi/nfc/IMiNfcAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/xiaomi/nfc/IMiNfcAdapter$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_activateSeInterface:I = 0x16

.field static final TRANSACTION_cancelMtaIntent:I = 0x15

.field static final TRANSACTION_cancelWaitTransmit:I = 0x11

.field static final TRANSACTION_deactivateSeInterface:I = 0x17

.field static final TRANSACTION_deleteLocalUrl:I = 0x13

.field static final TRANSACTION_disableCardOnly:I = 0x1d

.field static final TRANSACTION_disableReaderOnly:I = 0x1b

.field static final TRANSACTION_enableCardOnly:I = 0x1c

.field static final TRANSACTION_enableReaderOnly:I = 0x1a

.field static final TRANSACTION_extSmartcardApi:I = 0x9

.field static final TRANSACTION_getChipId:I = 0x7

.field static final TRANSACTION_getCustomRFConfig:I = 0xd

.field static final TRANSACTION_getDiscoveryTech:I = 0x5

.field static final TRANSACTION_getFeatureVersion:I = 0xb

.field static final TRANSACTION_getFwVersion:I = 0x8

.field static final TRANSACTION_getNfccDieid:I = 0x3

.field static final TRANSACTION_getSeRouting:I = 0x1

.field static final TRANSACTION_getVersion:I = 0xa

.field static final TRANSACTION_saveCustomRFConfigResult:I = 0xe

.field static final TRANSACTION_saveLocalUrl:I = 0x12

.field static final TRANSACTION_setConfig:I = 0x4

.field static final TRANSACTION_setCustomRFConfig:I = 0xf

.field static final TRANSACTION_setCustomRFConfigByIndex:I = 0xc

.field static final TRANSACTION_setDiscoveryTech:I = 0x6

.field static final TRANSACTION_setSeRouting:I = 0x2

.field static final TRANSACTION_startMtaIntent:I = 0x14

.field static final TRANSACTION_startPoll:I = 0x19

.field static final TRANSACTION_startWaitTransmit:I = 0x10

.field static final TRANSACTION_stopPoll:I = 0x18


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 139
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 140
    const-string v0, "com.xiaomi.nfc.IMiNfcAdapter"

    invoke-virtual {p0, p0, v0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 141
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/xiaomi/nfc/IMiNfcAdapter;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 148
    if-nez p0, :cond_0

    .line 149
    const/4 v0, 0x0

    return-object v0

    .line 151
    :cond_0
    const-string v0, "com.xiaomi.nfc.IMiNfcAdapter"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 152
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/xiaomi/nfc/IMiNfcAdapter;

    if-eqz v1, :cond_1

    .line 153
    move-object v1, v0

    check-cast v1, Lcom/xiaomi/nfc/IMiNfcAdapter;

    return-object v1

    .line 155
    :cond_1
    new-instance v1, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 159
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 5
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 163
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const v1, 0xffffff

    if-gt p1, v1, :cond_0

    .line 164
    const-string v1, "com.xiaomi.nfc.IMiNfcAdapter"

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 166
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 415
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 409
    :pswitch_0
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->disableCardOnly()V

    .line 410
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 411
    goto/16 :goto_0

    .line 402
    :pswitch_1
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->enableCardOnly()Z

    move-result v1

    .line 403
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 404
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 405
    goto/16 :goto_0

    .line 395
    .end local v1    # "_result":Z
    :pswitch_2
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->disableReaderOnly()Z

    move-result v1

    .line 396
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 397
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 398
    goto/16 :goto_0

    .line 388
    .end local v1    # "_result":Z
    :pswitch_3
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->enableReaderOnly()Z

    move-result v1

    .line 389
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 390
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 391
    goto/16 :goto_0

    .line 382
    .end local v1    # "_result":Z
    :pswitch_4
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->startPoll()V

    .line 383
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 384
    goto/16 :goto_0

    .line 374
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 375
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 376
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->stopPoll(I)V

    .line 377
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 378
    goto/16 :goto_0

    .line 366
    .end local v1    # "_arg0":I
    :pswitch_6
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->deactivateSeInterface()I

    move-result v1

    .line 367
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 368
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 369
    goto/16 :goto_0

    .line 359
    .end local v1    # "_result":I
    :pswitch_7
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->activateSeInterface()I

    move-result v1

    .line 360
    .restart local v1    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 361
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 362
    goto/16 :goto_0

    .line 353
    .end local v1    # "_result":I
    :pswitch_8
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->cancelMtaIntent()V

    .line 354
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 355
    goto/16 :goto_0

    .line 344
    :pswitch_9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 345
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 346
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->startMtaIntent(I)Z

    move-result v2

    .line 347
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 348
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 349
    goto/16 :goto_0

    .line 337
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Z
    :pswitch_a
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->deleteLocalUrl()V

    .line 338
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 339
    goto/16 :goto_0

    .line 328
    :pswitch_b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 329
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 330
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->saveLocalUrl(Ljava/lang/String;)Z

    move-result v2

    .line 331
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 332
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 333
    goto/16 :goto_0

    .line 321
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Z
    :pswitch_c
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->cancelWaitTransmit()V

    .line 322
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 323
    goto/16 :goto_0

    .line 308
    :pswitch_d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 310
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 312
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 313
    .local v3, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 314
    invoke-virtual {p0, v1, v2, v3}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->startWaitTransmit(Ljava/lang/String;II)Z

    move-result v4

    .line 315
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 316
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 317
    goto/16 :goto_0

    .line 298
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_result":Z
    :pswitch_e
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 299
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 300
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->setCustomRFConfig([B)Z

    move-result v2

    .line 301
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 302
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 303
    goto/16 :goto_0

    .line 287
    .end local v1    # "_arg0":[B
    .end local v2    # "_result":Z
    :pswitch_f
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 289
    .restart local v1    # "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 290
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 291
    invoke-virtual {p0, v1, v2}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->saveCustomRFConfigResult([BI)V

    .line 292
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 293
    goto/16 :goto_0

    .line 279
    .end local v1    # "_arg0":[B
    .end local v2    # "_arg1":I
    :pswitch_10
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getCustomRFConfig()I

    move-result v1

    .line 280
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 281
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 282
    goto/16 :goto_0

    .line 268
    .end local v1    # "_result":I
    :pswitch_11
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 270
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 271
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 272
    invoke-virtual {p0, v1, v2}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->setCustomRFConfigByIndex([BI)Z

    move-result v3

    .line 273
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 274
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 275
    goto/16 :goto_0

    .line 258
    .end local v1    # "_arg0":[B
    .end local v2    # "_arg1":I
    .end local v3    # "_result":Z
    :pswitch_12
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 259
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 260
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getFeatureVersion(Ljava/lang/String;)I

    move-result v2

    .line 261
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 262
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 263
    goto/16 :goto_0

    .line 250
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_13
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getVersion()I

    move-result v1

    .line 251
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 252
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 253
    goto/16 :goto_0

    .line 241
    .end local v1    # "_result":I
    :pswitch_14
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 242
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 243
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->extSmartcardApi(I)I

    move-result v2

    .line 244
    .restart local v2    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 245
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 246
    goto/16 :goto_0

    .line 233
    .end local v1    # "_arg0":I
    .end local v2    # "_result":I
    :pswitch_15
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getFwVersion()Ljava/lang/String;

    move-result-object v1

    .line 234
    .local v1, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 235
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 236
    goto :goto_0

    .line 226
    .end local v1    # "_result":Ljava/lang/String;
    :pswitch_16
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getChipId()Ljava/lang/String;

    move-result-object v1

    .line 227
    .restart local v1    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 228
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 229
    goto :goto_0

    .line 215
    .end local v1    # "_result":Ljava/lang/String;
    :pswitch_17
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 217
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 218
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 219
    invoke-virtual {p0, v1, v2}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->setDiscoveryTech(II)Z

    move-result v3

    .line 220
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 221
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 222
    goto :goto_0

    .line 205
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_result":Z
    :pswitch_18
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 206
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 207
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getDiscoveryTech(I)I

    move-result v2

    .line 208
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 209
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 210
    goto :goto_0

    .line 195
    .end local v1    # "_arg0":I
    .end local v2    # "_result":I
    :pswitch_19
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 196
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 197
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->setConfig(Ljava/lang/String;)I

    move-result v2

    .line 198
    .restart local v2    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 199
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 200
    goto :goto_0

    .line 187
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_1a
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getNfccDieid()[B

    move-result-object v1

    .line 188
    .local v1, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 189
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 190
    goto :goto_0

    .line 178
    .end local v1    # "_result":[B
    :pswitch_1b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 179
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 180
    invoke-virtual {p0, v1}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->setSeRouting(I)Z

    move-result v2

    .line 181
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 182
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 183
    goto :goto_0

    .line 170
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Z
    :pswitch_1c
    invoke-virtual {p0}, Lcom/xiaomi/nfc/IMiNfcAdapter$Stub;->getSeRouting()I

    move-result v1

    .line 171
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 172
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 173
    nop

    .line 418
    .end local v1    # "_result":I
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
