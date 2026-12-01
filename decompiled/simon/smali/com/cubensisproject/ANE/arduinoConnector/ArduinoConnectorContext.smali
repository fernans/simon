.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;
.super Lcom/adobe/fre/FREContext;
.source "ArduinoConnectorContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$bytesAvailableFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$disconnectFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$getLastErrorFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$isConnectedFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$resetFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$searchForFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$setBaudrateFunction;,
        Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;
    }
.end annotation


# static fields
.field private static final ACTION_USB_PERMISSION:Ljava/lang/String; = "com.cubensisproject.ANE.ArduinoConnector.USB_PERMISSION"

.field public static final DATABITS_5:I = 0x5

.field public static final DATABITS_6:I = 0x6

.field public static final DATABITS_7:I = 0x7

.field public static final DATABITS_8:I = 0x8

.field private static final DEFAULT_BAUD_RATE:I = 0x1c200

.field private static final DEFAULT_DATA_BITS:I = 0x8

.field private static final DEFAULT_PARITY:I = 0x0

.field private static final DEFAULT_STOP_BITS:I = 0x1

.field private static final ENABLE_ASYNC_READS:Z = false

.field public static final FLOWCONTROL_NONE:I = 0x0

.field public static final FLOWCONTROL_RTSCTS_IN:I = 0x1

.field public static final FLOWCONTROL_RTSCTS_OUT:I = 0x2

.field public static final FLOWCONTROL_XONXOFF_IN:I = 0x4

.field public static final FLOWCONTROL_XONXOFF_OUT:I = 0x8

.field public static final FTDI_DEVICE_IN_REQTYPE:I = 0xc0

.field public static final FTDI_DEVICE_OUT_REQTYPE:I = 0x40

.field private static final MODEM_STATUS_HEADER_LENGTH:I = 0x2

.field public static final PARITY_EVEN:I = 0x2

.field public static final PARITY_MARK:I = 0x3

.field public static final PARITY_NONE:I = 0x0

.field public static final PARITY_ODD:I = 0x1

.field public static final PARITY_SPACE:I = 0x4

.field private static final SIO_MODEM_CTRL_REQUEST:I = 0x1

.field private static final SIO_RESET_REQUEST:I = 0x0

.field private static final SIO_RESET_SIO:I = 0x0

.field private static final SIO_SET_BAUD_RATE_REQUEST:I = 0x3

.field private static final SIO_SET_DATA_REQUEST:I = 0x4

.field private static final SIO_SET_FLOW_CTRL_REQUEST:I = 0x2

.field public static final STOPBITS_1:I = 0x1

.field public static final STOPBITS_1_5:I = 0x3

.field public static final STOPBITS_2:I = 0x2

.field private static final TAG:Ljava/lang/String; = "FERNANS"

.field public static final USB_ENDPOINT_IN:I = 0x80

.field public static final USB_ENDPOINT_OUT:I = 0x0

.field public static final USB_READ_TIMEOUT_MILLIS:I = 0x1388

.field public static final USB_RECIP_DEVICE:I = 0x0

.field public static final USB_RECIP_ENDPOINT:I = 0x2

.field public static final USB_RECIP_INTERFACE:I = 0x1

.field public static final USB_RECIP_OTHER:I = 0x3

.field public static final USB_TYPE_CLASS:I = 0x0

.field public static final USB_TYPE_RESERVED:I = 0x0

.field public static final USB_TYPE_STANDARD:I = 0x0

.field public static final USB_TYPE_VENDOR:I = 0x0

.field public static final USB_WRITE_TIMEOUT_MILLIS:I = 0x1388


# instance fields
.field private activity:Landroid/app/Activity;

.field arduinoValidIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private buffer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field private bufferOut:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field private conectado:Z

.field private connection:Landroid/hardware/usb/UsbDeviceConnection;

.field private controlinterf:Landroid/hardware/usb/UsbInterface;

.field private datainterf:Landroid/hardware/usb/UsbInterface;

.field private device:Landroid/hardware/usb/UsbDevice;

.field private input:Landroid/hardware/usb/UsbEndpoint;

.field private lastError:Ljava/lang/String;

.field private mBaudRate:I

.field private mDataBits:I

.field private mInterface:I

.field private mMaxPacketSize:I

.field private mParity:I

.field private mStopBits:I

.field private mType:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

.field private final mUsbPermissionReceiver:Landroid/content/BroadcastReceiver;

.field private manager:Landroid/hardware/usb/UsbManager;

.field private output:Landroid/hardware/usb/UsbEndpoint;

.field private standarUsb:Z

.field private thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 95
    invoke-direct {p0}, Lcom/adobe/fre/FREContext;-><init>()V

    .line 42
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    .line 43
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    .line 46
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    .line 47
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->controlinterf:Landroid/hardware/usb/UsbInterface;

    .line 48
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    .line 49
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->input:Landroid/hardware/usb/UsbEndpoint;

    .line 50
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->output:Landroid/hardware/usb/UsbEndpoint;

    .line 51
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    .line 52
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->thread:Ljava/lang/Thread;

    .line 78
    iput-boolean v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->standarUsb:Z

    .line 79
    const v0, 0x1c200

    iput v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mBaudRate:I

    .line 80
    const/16 v0, 0x8

    iput v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mDataBits:I

    .line 81
    iput v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mParity:I

    .line 82
    iput v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mStopBits:I

    .line 85
    const-string v0, ""

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    .line 89
    iput-boolean v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->conectado:Z

    .line 163
    iput v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mInterface:I

    .line 164
    const/16 v0, 0x40

    iput v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mMaxPacketSize:I

    .line 372
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->arduinoValidIds:Ljava/util/List;

    .line 440
    new-instance v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$1;

    invoke-direct {v0, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$1;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mUsbPermissionReceiver:Landroid/content/BroadcastReceiver;

    .line 96
    const-string v0, "FERNANS"

    const-string v1, "ArduinoConnectorContext:ArduinoConnectorContext"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    return-void
.end method

.method static synthetic access$0(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbDevice;
    .locals 1
    .parameter

    .prologue
    .line 46
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/app/Activity;
    .locals 1
    .parameter

    .prologue
    .line 42
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$10(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;
    .locals 1
    .parameter

    .prologue
    .line 86
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;II)V
    .locals 0
    .parameter
    .parameter
    .parameter

    .prologue
    .line 383
    invoke-direct {p0, p1, p2}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->arduinoAddId(II)V

    return-void
.end method

.method static synthetic access$3(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/lang/String;
    .locals 1
    .parameter

    .prologue
    .line 85
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;I)V
    .locals 0
    .parameter
    .parameter

    .prologue
    .line 79
    iput p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mBaudRate:I

    return-void
.end method

.method static synthetic access$5(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbManager;
    .locals 1
    .parameter

    .prologue
    .line 43
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    return-object v0
.end method

.method static synthetic access$6(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Z
    .locals 1
    .parameter

    .prologue
    .line 89
    iget-boolean v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->conectado:Z

    return v0
.end method

.method static synthetic access$7(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 563
    invoke-direct {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->desconectar()V

    return-void
.end method

.method static synthetic access$8(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbDeviceConnection;
    .locals 1
    .parameter

    .prologue
    .line 51
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    return-object v0
.end method

.method static synthetic access$9(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;
    .locals 1
    .parameter

    .prologue
    .line 87
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    return-object v0
.end method

.method private arduinoAddId(II)V
    .locals 3
    .parameter "vid"
    .parameter "pid"

    .prologue
    .line 384
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->arduinoValidIds:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    return-void
.end method

.method private buscarArduino()Landroid/hardware/usb/UsbDevice;
    .locals 10

    .prologue
    const/4 v9, 0x0

    const-string v8, "FERNANS"

    .line 347
    const-string v6, "FERNANS"

    const-string v6, "buscarArduino:"

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    iget-object v6, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->arduinoValidIds:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_0

    .line 349
    const-string v6, "FERNANS"

    const-string v6, "a\u00f1adiendo Ids base:"

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    const/16 v6, 0x403

    const/16 v7, 0x6001

    invoke-direct {p0, v6, v7}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->arduinoAddId(II)V

    .line 351
    const/16 v6, 0x2341

    const/16 v7, 0x42

    invoke-direct {p0, v6, v7}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->arduinoAddId(II)V

    .line 353
    :cond_0
    iget-object v6, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    if-eqz v6, :cond_3

    .line 354
    iget-object v6, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    invoke-virtual {v6}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v2

    .line 355
    .local v2, deviceList:Ljava/util/HashMap;,"Ljava/util/HashMap<Ljava/lang/String;Landroid/hardware/usb/UsbDevice;>;"
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 356
    .local v1, deviceIterator:Ljava/util/Iterator;,"Ljava/util/Iterator<Landroid/hardware/usb/UsbDevice;>;"
    const-string v6, "FERNANS"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "  deviceIterator:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 367
    const-string v6, "buscarArduino: not found"

    iput-object v6, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    move-object v6, v9

    .line 369
    .end local v1           #deviceIterator:Ljava/util/Iterator;,"Ljava/util/Iterator<Landroid/hardware/usb/UsbDevice;>;"
    .end local v2           #deviceList:Ljava/util/HashMap;,"Ljava/util/HashMap<Ljava/lang/String;Landroid/hardware/usb/UsbDevice;>;"
    :goto_0
    return-object v6

    .line 358
    .restart local v1       #deviceIterator:Ljava/util/Iterator;,"Ljava/util/Iterator<Landroid/hardware/usb/UsbDevice;>;"
    .restart local v2       #deviceList:Ljava/util/HashMap;,"Ljava/util/HashMap<Ljava/lang/String;Landroid/hardware/usb/UsbDevice;>;"
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbDevice;

    .line 359
    .local v0, deviceItem:Landroid/hardware/usb/UsbDevice;
    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v4

    .line 360
    .local v4, vid:I
    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v3

    .line 361
    .local v3, pid:I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 362
    .local v5, vpid:Ljava/lang/String;
    const-string v6, "FERNANS"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "    deviceItem: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    invoke-direct {p0, v5}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buscarId(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    move-object v6, v0

    goto :goto_0

    .end local v0           #deviceItem:Landroid/hardware/usb/UsbDevice;
    .end local v1           #deviceIterator:Ljava/util/Iterator;,"Ljava/util/Iterator<Landroid/hardware/usb/UsbDevice;>;"
    .end local v2           #deviceList:Ljava/util/HashMap;,"Ljava/util/HashMap<Ljava/lang/String;Landroid/hardware/usb/UsbDevice;>;"
    .end local v3           #pid:I
    .end local v4           #vid:I
    .end local v5           #vpid:Ljava/lang/String;
    :cond_3
    move-object v6, v9

    .line 369
    goto :goto_0
.end method

.method private buscarControlInterface()Landroid/hardware/usb/UsbInterface;
    .locals 5

    .prologue
    const/4 v3, 0x0

    const-string v4, "FERNANS"

    .line 389
    const-string v1, "FERNANS"

    const-string v1, "buscarControlInterface:"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    if-eqz v1, :cond_1

    .line 391
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v0

    .line 392
    .local v0, interfaceCount:I
    const-string v1, "FERNANS"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  interface count: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v1

    .line 396
    .end local v0           #interfaceCount:I
    :goto_0
    return-object v1

    .line 394
    .restart local v0       #interfaceCount:I
    :cond_0
    const-string v1, "buscarControlInterface: not interface 0"

    iput-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    move-object v1, v3

    .line 395
    goto :goto_0

    .end local v0           #interfaceCount:I
    :cond_1
    move-object v1, v3

    .line 396
    goto :goto_0
.end method

.method private buscarDataInterface()Landroid/hardware/usb/UsbInterface;
    .locals 6

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    const-string v5, "FERNANS"

    .line 400
    const-string v1, "FERNANS"

    const-string v1, "buscarDataInterface:"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    if-eqz v1, :cond_2

    .line 402
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v0

    .line 403
    .local v0, interfaceCount:I
    const-string v1, "FERNANS"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  interface count: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    if-le v0, v3, :cond_0

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1, v3}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v1

    .line 408
    .end local v0           #interfaceCount:I
    :goto_0
    return-object v1

    .line 405
    .restart local v0       #interfaceCount:I
    :cond_0
    if-lez v0, :cond_1

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v1

    goto :goto_0

    .line 406
    :cond_1
    const-string v1, "buscarDataInterface: not interface 0"

    iput-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    move-object v1, v4

    .line 407
    goto :goto_0

    .end local v0           #interfaceCount:I
    :cond_2
    move-object v1, v4

    .line 408
    goto :goto_0
.end method

.method private buscarId(Ljava/lang/String;)Z
    .locals 3
    .parameter "vpid"

    .prologue
    .line 374
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->arduinoValidIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 381
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 374
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 376
    .local v0, s:Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 378
    const/4 v1, 0x1

    goto :goto_0
.end method

.method private buscarInputEndpoint()Landroid/hardware/usb/UsbEndpoint;
    .locals 5

    .prologue
    .line 412
    const-string v3, "FERNANS"

    const-string v4, "buscarInputEndpoint:"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    if-eqz v3, :cond_0

    .line 414
    const/4 v0, 0x0

    .line 415
    .local v0, endpoint:Landroid/hardware/usb/UsbEndpoint;
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v3}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v1

    .line 416
    .local v1, endpointCount:I
    const/4 v2, 0x0

    .local v2, i:I
    :goto_0
    if-lt v2, v1, :cond_1

    .line 420
    if-nez v0, :cond_0

    const-string v3, "buscarInputEndPoint: not found"

    iput-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    .line 422
    .end local v0           #endpoint:Landroid/hardware/usb/UsbEndpoint;
    .end local v1           #endpointCount:I
    .end local v2           #i:I
    :cond_0
    const/4 v3, 0x0

    :goto_1
    return-object v3

    .line 417
    .restart local v0       #endpoint:Landroid/hardware/usb/UsbEndpoint;
    .restart local v1       #endpointCount:I
    .restart local v2       #i:I
    :cond_1
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v3, v2}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v0

    .line 418
    invoke-virtual {v0}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v3

    const/16 v4, 0x80

    if-ne v3, v4, :cond_2

    move-object v3, v0

    goto :goto_1

    .line 416
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private buscarOutputEndpoint()Landroid/hardware/usb/UsbEndpoint;
    .locals 5

    .prologue
    .line 426
    const-string v3, "FERNANS"

    const-string v4, "buscarOutputEndpoint:"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    if-eqz v3, :cond_0

    .line 428
    const/4 v0, 0x0

    .line 429
    .local v0, endpoint:Landroid/hardware/usb/UsbEndpoint;
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v3}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v1

    .line 430
    .local v1, endpointCount:I
    const/4 v2, 0x0

    .local v2, i:I
    :goto_0
    if-lt v2, v1, :cond_1

    .line 434
    if-nez v0, :cond_0

    const-string v3, "buscarOutputEndPoint: not found"

    iput-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    .line 436
    .end local v0           #endpoint:Landroid/hardware/usb/UsbEndpoint;
    .end local v1           #endpointCount:I
    .end local v2           #i:I
    :cond_0
    const/4 v3, 0x0

    :goto_1
    return-object v3

    .line 431
    .restart local v0       #endpoint:Landroid/hardware/usb/UsbEndpoint;
    .restart local v1       #endpointCount:I
    .restart local v2       #i:I
    :cond_1
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v3, v2}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v0

    .line 432
    invoke-virtual {v0}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v3

    if-nez v3, :cond_2

    move-object v3, v0

    goto :goto_1

    .line 430
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private convertBaudrate(I)[J
    .locals 21
    .parameter "baudrate"

    .prologue
    .line 268
    const v17, 0x16e3600

    div-int v7, v17, p1

    .line 269
    .local v7, divisor:I
    const/4 v6, 0x0

    .line 270
    .local v6, bestDivisor:I
    const/4 v4, 0x0

    .line 271
    .local v4, bestBaud:I
    const/4 v5, 0x0

    .line 272
    .local v5, bestBaudDiff:I
    const/16 v17, 0x8

    move/from16 v0, v17

    new-array v0, v0, [I

    move-object v10, v0

    const/16 v17, 0x1

    const/16 v18, 0x3

    aput v18, v10, v17

    const/16 v17, 0x2

    const/16 v18, 0x2

    aput v18, v10, v17

    const/16 v17, 0x3

    const/16 v18, 0x4

    aput v18, v10, v17

    const/16 v17, 0x4

    const/16 v18, 0x1

    aput v18, v10, v17

    const/16 v17, 0x5

    const/16 v18, 0x5

    aput v18, v10, v17

    const/16 v17, 0x6

    const/16 v18, 0x6

    aput v18, v10, v17

    const/16 v17, 0x7

    const/16 v18, 0x7

    aput v18, v10, v17

    .line 274
    .local v10, fracCode:[I
    const/4 v11, 0x0

    .local v11, i:I
    :goto_0
    const/16 v17, 0x2

    move v0, v11

    move/from16 v1, v17

    if-lt v0, v1, :cond_3

    .line 317
    :cond_0
    shr-int/lit8 v17, v6, 0x3

    and-int/lit8 v18, v6, 0x7

    aget v18, v10, v18

    shl-int/lit8 v18, v18, 0xe

    or-int v17, v17, v18

    move/from16 v0, v17

    int-to-long v0, v0

    move-wide v8, v0

    .line 319
    .local v8, encodedDivisor:J
    const-wide/16 v17, 0x1

    cmp-long v17, v8, v17

    if-nez v17, :cond_b

    .line 320
    const-wide/16 v8, 0x0

    .line 326
    :cond_1
    :goto_1
    const-wide/32 v17, 0xffff

    and-long v15, v8, v17

    .line 328
    .local v15, value:J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mType:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v17, v0

    sget-object v18, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;->TYPE_2232C:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    if-eq v0, v1, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mType:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v17, v0

    sget-object v18, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;->TYPE_2232H:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    if-eq v0, v1, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mType:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v17, v0

    sget-object v18, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;->TYPE_4232H:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    if-ne v0, v1, :cond_c

    .line 329
    :cond_2
    const/16 v17, 0x8

    shr-long v17, v8, v17

    const-wide/32 v19, 0xffff

    and-long v12, v17, v19

    .line 330
    .local v12, index:J
    const-wide/32 v17, 0xff00

    and-long v12, v12, v17

    .line 331
    const-wide/16 v17, 0x0

    or-long v12, v12, v17

    .line 337
    :goto_2
    const/16 v17, 0x3

    move/from16 v0, v17

    new-array v0, v0, [J

    move-object/from16 v17, v0

    const/16 v18, 0x0

    .line 338
    move v0, v4

    int-to-long v0, v0

    move-wide/from16 v19, v0

    aput-wide v19, v17, v18

    const/16 v18, 0x1

    aput-wide v12, v17, v18

    const/16 v18, 0x2

    aput-wide v15, v17, v18

    .line 337
    return-object v17

    .line 275
    .end local v8           #encodedDivisor:J
    .end local v12           #index:J
    .end local v15           #value:J
    :cond_3
    add-int v14, v7, v11

    .line 279
    .local v14, tryDivisor:I
    const/16 v17, 0x8

    move v0, v14

    move/from16 v1, v17

    if-gt v0, v1, :cond_7

    .line 280
    const/16 v14, 0x8

    .line 295
    :cond_4
    :goto_3
    const v17, 0x16e3600

    div-int/lit8 v18, v14, 0x2

    add-int v17, v17, v18

    div-int v3, v17, v14

    .line 298
    .local v3, baudEstimate:I
    move v0, v3

    move/from16 v1, p1

    if-ge v0, v1, :cond_a

    .line 299
    sub-int v2, p1, v3

    .line 304
    .local v2, baudDiff:I
    :goto_4
    if-eqz v11, :cond_5

    if-ge v2, v5, :cond_6

    .line 306
    :cond_5
    move v6, v14

    .line 307
    move v4, v3

    .line 308
    move v5, v2

    .line 309
    if-eqz v2, :cond_0

    .line 274
    :cond_6
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    .line 281
    .end local v2           #baudDiff:I
    .end local v3           #baudEstimate:I
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mType:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v17, v0

    sget-object v18, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;->TYPE_AM:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    if-eq v0, v1, :cond_8

    const/16 v17, 0xc

    move v0, v14

    move/from16 v1, v17

    if-ge v0, v1, :cond_8

    .line 282
    const/16 v14, 0xc

    goto :goto_3

    .line 283
    :cond_8
    const/16 v17, 0x10

    move v0, v7

    move/from16 v1, v17

    if-ge v0, v1, :cond_9

    .line 284
    const/16 v14, 0x10

    goto :goto_3

    .line 286
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mType:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v17, v0

    sget-object v18, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;->TYPE_AM:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$DeviceType;

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    if-eq v0, v1, :cond_4

    .line 288
    const v17, 0x1ffff

    move v0, v14

    move/from16 v1, v17

    if-le v0, v1, :cond_4

    .line 289
    const v14, 0x1ffff

    goto :goto_3

    .line 301
    .restart local v3       #baudEstimate:I
    :cond_a
    sub-int v2, v3, p1

    .restart local v2       #baudDiff:I
    goto :goto_4

    .line 321
    .end local v2           #baudDiff:I
    .end local v3           #baudEstimate:I
    .end local v14           #tryDivisor:I
    .restart local v8       #encodedDivisor:J
    :cond_b
    const-wide/16 v17, 0x4001

    cmp-long v17, v8, v17

    if-nez v17, :cond_1

    .line 322
    const-wide/16 v8, 0x1

    goto/16 :goto_1

    .line 333
    .restart local v15       #value:J
    :cond_c
    const/16 v17, 0x10

    shr-long v17, v8, v17

    const-wide/32 v19, 0xffff

    and-long v12, v17, v19

    .restart local v12       #index:J
    goto/16 :goto_2
.end method

.method private desconectar()V
    .locals 8

    .prologue
    const/4 v5, 0x0

    const/4 v3, 0x0

    .line 564
    const-string v0, "FERNANS"

    const-string v1, "desconectar"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    if-eqz v0, :cond_2

    .line 567
    iput-boolean v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->conectado:Z

    .line 568
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x22

    move v4, v3

    move v6, v3

    move v7, v3

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 570
    :try_start_0
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDeviceConnection;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 572
    :goto_0
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 573
    :cond_0
    iput-object v5, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    .line 574
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 575
    :cond_1
    iput-object v5, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    .line 576
    iput-object v5, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->thread:Ljava/lang/Thread;

    .line 578
    :cond_2
    return-void

    .line 571
    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method _toast(Ljava/lang/CharSequence;)V
    .locals 2
    .parameter "text"

    .prologue
    .line 466
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$2;

    invoke-direct {v1, p0, p1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$2;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 473
    return-void
.end method

.method protected conectar()V
    .locals 8

    .prologue
    .line 476
    const-string v0, "FERNANS"

    const-string v1, "conectar"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    const-string v0, "Conectando..."

    invoke-virtual {p0, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V

    .line 480
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    if-eqz v0, :cond_0

    .line 482
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    .line 483
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v0, v1}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 485
    :goto_0
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    if-eqz v0, :cond_0

    .line 488
    invoke-direct {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buscarControlInterface()Landroid/hardware/usb/UsbInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->controlinterf:Landroid/hardware/usb/UsbInterface;

    .line 490
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->controlinterf:Landroid/hardware/usb/UsbInterface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 491
    const-string v0, "Could not claim control interface."

    invoke-virtual {p0, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V

    .line 561
    :cond_0
    :goto_1
    return-void

    .line 497
    :cond_1
    invoke-direct {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buscarDataInterface()Landroid/hardware/usb/UsbInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    .line 499
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 500
    const-string v0, "Could not claim data interface."

    invoke-virtual {p0, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 503
    :cond_2
    invoke-direct {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buscarInputEndpoint()Landroid/hardware/usb/UsbEndpoint;

    move-result-object v0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->input:Landroid/hardware/usb/UsbEndpoint;

    .line 505
    invoke-direct {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buscarOutputEndpoint()Landroid/hardware/usb/UsbEndpoint;

    move-result-object v0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->output:Landroid/hardware/usb/UsbEndpoint;

    .line 509
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    .line 510
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    .line 513
    iget-boolean v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->standarUsb:Z

    if-eqz v0, :cond_4

    .line 525
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x21

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 526
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x21

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 527
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x21

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 528
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x21

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 529
    iget v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mBaudRate:I

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->setParameters(IIII)V

    .line 531
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x21

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 532
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x22

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 533
    iget v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mBaudRate:I

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->setParameters(IIII)V

    .line 535
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x21

    const/16 v2, 0x21

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 552
    :goto_2
    const-string v0, "conectado"

    invoke-virtual {p0, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V

    .line 553
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->conectado:Z

    .line 555
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->thread:Ljava/lang/Thread;

    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->thread:Ljava/lang/Thread;

    .line 557
    :cond_3
    :try_start_1
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1

    .line 558
    :catch_0
    move-exception v0

    goto/16 :goto_1

    .line 543
    :cond_4
    iget v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mBaudRate:I

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->setParameters(IIII)V

    .line 544
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x40

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 545
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x40

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 546
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v1, 0x40

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    goto :goto_2

    .line 484
    :catch_1
    move-exception v0

    goto/16 :goto_0
.end method

.method public dispose()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 121
    invoke-direct {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->desconectar()V

    .line 123
    :try_start_0
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mUsbPermissionReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    :goto_0
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    .line 126
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->output:Landroid/hardware/usb/UsbEndpoint;

    .line 127
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->input:Landroid/hardware/usb/UsbEndpoint;

    .line 128
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->controlinterf:Landroid/hardware/usb/UsbInterface;

    .line 129
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->datainterf:Landroid/hardware/usb/UsbInterface;

    .line 130
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    .line 131
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    .line 132
    iput-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->thread:Ljava/lang/Thread;

    .line 133
    return-void

    .line 124
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public getFunctions()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/adobe/fre/FREFunction;",
            ">;"
        }
    .end annotation

    .prologue
    .line 585
    const-string v1, "FERNANS"

    const-string v2, "getFunctions:Map"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 588
    .local v0, map:Ljava/util/Map;,"Ljava/util/Map<Ljava/lang/String;Lcom/adobe/fre/FREFunction;>;"
    const-string v1, "searchFor"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$searchForFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$searchForFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 589
    const-string v1, "connect"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    const-string v1, "disconnect"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$disconnectFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$disconnectFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 591
    const-string v1, "isConnected"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$isConnectedFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$isConnectedFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    const-string v1, "write"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    const-string v1, "read"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 594
    const-string v1, "bytesAvailable"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$bytesAvailableFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$bytesAvailableFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 595
    const-string v1, "reset"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$resetFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$resetFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    const-string v1, "lastError"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$getLastErrorFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$getLastErrorFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    const-string v1, "baudrate"

    new-instance v2, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$setBaudrateFunction;

    invoke-direct {v2, p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$setBaudrateFunction;-><init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    return-object v0
.end method

.method public init()V
    .locals 5

    .prologue
    const-string v4, "FERNANS"

    .line 100
    const-string v0, "FERNANS"

    const-string v0, "init:"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-virtual {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    .line 102
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    if-nez v0, :cond_0

    const-string v0, "init: no activity"

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    .line 117
    :goto_0
    return-void

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "usb"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbManager;

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    .line 105
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->manager:Landroid/hardware/usb/UsbManager;

    if-nez v0, :cond_1

    const-string v0, "init: no manager"

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->lastError:Ljava/lang/String;

    goto :goto_0

    .line 107
    :cond_1
    invoke-direct {p0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buscarArduino()Landroid/hardware/usb/UsbDevice;

    move-result-object v0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    .line 109
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    if-eqz v0, :cond_2

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeviceClass: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getDeviceClass()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getDeviceClass()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->standarUsb:Z

    .line 115
    :cond_2
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mUsbPermissionReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.cubensisproject.ANE.ArduinoConnector.USB_PERMISSION"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 116
    const-string v0, "FERNANS"

    const-string v0, "init:END"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 111
    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public run()V
    .locals 15

    .prologue
    .line 806
    const-string v10, "Init Thread"

    invoke-virtual {p0, v10}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V

    .line 807
    const/4 v3, 0x1

    .line 808
    .local v3, longDelay:Z
    :cond_0
    :goto_0
    iget-boolean v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->conectado:Z

    if-nez v10, :cond_1

    .line 873
    const-string v10, "End Thread"

    invoke-virtual {p0, v10}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V

    .line 874
    return-void

    .line 811
    :cond_1
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    if-eqz v10, :cond_3

    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->output:Landroid/hardware/usb/UsbEndpoint;

    if-eqz v10, :cond_3

    .line 812
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    if-eqz v10, :cond_3

    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_3

    .line 814
    const/4 v9, 0x0

    .line 815
    .local v9, tosend:I
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    monitor-enter v10

    .line 816
    :try_start_0
    iget-object v11, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    new-array v5, v11, [B

    .line 818
    .local v5, outbuffer:[B
    const/4 v1, 0x0

    .local v1, i:I
    :goto_1
    array-length v11, v5

    if-lt v1, v11, :cond_7

    .line 815
    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 824
    if-eqz v9, :cond_3

    .line 825
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    monitor-enter v10

    .line 827
    :try_start_1
    iget-object v11, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v12, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->output:Landroid/hardware/usb/UsbEndpoint;

    const/4 v13, 0x0

    invoke-virtual {v11, v12, v5, v9, v13}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v8

    .line 830
    .local v8, sended:I
    if-ge v8, v9, :cond_2

    .line 832
    move v6, v9

    .local v6, pos:I
    :goto_2
    if-gt v6, v8, :cond_8

    .line 825
    .end local v6           #pos:I
    :cond_2
    monitor-exit v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 836
    const/4 v3, 0x0

    .line 842
    .end local v1           #i:I
    .end local v5           #outbuffer:[B
    .end local v8           #sended:I
    .end local v9           #tosend:I
    :cond_3
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    if-eqz v10, :cond_6

    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->input:Landroid/hardware/usb/UsbEndpoint;

    if-eqz v10, :cond_6

    .line 843
    const/16 v10, 0x64

    new-array v2, v10, [B

    .line 844
    .local v2, inbuffer:[B
    const/4 v7, 0x0

    .line 845
    .local v7, received:I
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    monitor-enter v10

    .line 846
    :try_start_2
    iget-object v11, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v12, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->input:Landroid/hardware/usb/UsbEndpoint;

    array-length v13, v2

    const/4 v14, 0x1

    invoke-virtual {v11, v12, v2, v13, v14}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v7

    .line 845
    monitor-exit v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 849
    iget-boolean v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->standarUsb:Z

    if-nez v10, :cond_4

    add-int/lit8 v7, v7, -0x2

    .line 850
    :cond_4
    if-lez v7, :cond_6

    .line 853
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    if-eqz v10, :cond_5

    .line 854
    iget-object v10, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    monitor-enter v10

    .line 855
    :try_start_3
    iget-boolean v11, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->standarUsb:Z

    if-eqz v11, :cond_9

    const/4 v11, 0x0

    move v4, v11

    .line 856
    .local v4, offset:I
    :goto_3
    const/4 v1, 0x0

    .restart local v1       #i:I
    :goto_4
    if-lt v1, v7, :cond_a

    .line 854
    monitor-exit v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 861
    .end local v1           #i:I
    .end local v4           #offset:I
    :cond_5
    const/4 v3, 0x0

    .line 867
    .end local v2           #inbuffer:[B
    .end local v7           #received:I
    :cond_6
    if-eqz v3, :cond_0

    .line 868
    const-wide/16 v10, 0xa

    :try_start_4
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_0

    .line 871
    :catch_0
    move-exception v10

    goto/16 :goto_0

    .line 819
    .restart local v1       #i:I
    .restart local v5       #outbuffer:[B
    .restart local v9       #tosend:I
    :cond_7
    :try_start_5
    iget-object v11, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    const/4 v12, 0x0

    invoke-interface {v11, v12}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    .line 820
    .local v0, d:B
    aput-byte v0, v5, v1

    .line 821
    add-int/lit8 v9, v1, 0x1

    .line 818
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 815
    .end local v0           #d:B
    .end local v1           #i:I
    .end local v5           #outbuffer:[B
    :catchall_0
    move-exception v11

    monitor-exit v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v11

    .line 832
    .restart local v1       #i:I
    .restart local v5       #outbuffer:[B
    .restart local v6       #pos:I
    .restart local v8       #sended:I
    :cond_8
    :try_start_6
    iget-object v11, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->bufferOut:Ljava/util/List;

    const/4 v12, 0x0

    const/4 v13, 0x1

    sub-int v13, v6, v13

    aget-byte v13, v5, v13

    invoke-static {v13}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v13

    invoke-interface {v11, v12, v13}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_2

    .line 825
    .end local v6           #pos:I
    .end local v8           #sended:I
    :catchall_1
    move-exception v11

    monitor-exit v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v11

    .line 845
    .end local v1           #i:I
    .end local v5           #outbuffer:[B
    .end local v9           #tosend:I
    .restart local v2       #inbuffer:[B
    .restart local v7       #received:I
    :catchall_2
    move-exception v11

    :try_start_7
    monitor-exit v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v11

    .line 855
    :cond_9
    const/4 v11, 0x2

    move v4, v11

    goto :goto_3

    .line 857
    .restart local v1       #i:I
    .restart local v4       #offset:I
    :cond_a
    :try_start_8
    iget-object v11, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->buffer:Ljava/util/List;

    add-int v12, v1, v4

    aget-byte v12, v2, v12

    invoke-static {v12}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 856
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 854
    .end local v1           #i:I
    .end local v4           #offset:I
    :catchall_3
    move-exception v11

    monitor-exit v10
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw v11
.end method

.method public setBaudRate(I)I
    .locals 4
    .parameter "baudRate"

    .prologue
    .line 169
    const-string v0, "FERNANS"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setBaudRate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    if-eqz v0, :cond_0

    .line 171
    iget v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mBaudRate:I

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->setParameters(IIII)V

    .line 173
    :cond_0
    return p1
.end method

.method public setParameters(IIII)V
    .locals 23
    .parameter "baudRate"
    .parameter "dataBits"
    .parameter "stopBits"
    .parameter "parity"

    .prologue
    .line 177
    const-string v2, "FERNANS"

    const-string v3, "setParameters: "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->standarUsb:Z

    move v2, v0

    if-eqz v2, :cond_0

    .line 186
    const/16 v19, 0x0

    .line 187
    .local v19, stopBitsByte:B
    packed-switch p3, :pswitch_data_0

    .line 193
    :goto_0
    const/16 v18, 0x0

    .line 194
    .local v18, parityBitesByte:B
    packed-switch p4, :pswitch_data_1

    .line 200
    :goto_1
    const/4 v2, 0x7

    new-array v7, v2, [B

    const/4 v2, 0x0

    .line 203
    move/from16 v0, p1

    and-int/lit16 v0, v0, 0xff

    move v3, v0

    int-to-byte v3, v3

    aput-byte v3, v7, v2

    const/4 v2, 0x1

    .line 204
    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v7, v2

    const/4 v2, 0x2

    .line 205
    shr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v7, v2

    const/4 v2, 0x3

    .line 206
    shr-int/lit8 v3, p1, 0x18

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v7, v2

    const/4 v2, 0x4

    .line 207
    aput-byte v19, v7, v2

    const/4 v2, 0x5

    .line 208
    aput-byte v18, v7, v2

    const/4 v2, 0x6

    .line 209
    move/from16 v0, p2

    int-to-byte v0, v0

    move v3, v0

    .line 202
    aput-byte v3, v7, v2

    .line 211
    .local v7, msg:[B
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    move-object v2, v0

    const/16 v3, 0x21

    const/16 v4, 0x20

    const/4 v5, 0x0

    const/4 v6, 0x0

    array-length v8, v7

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 260
    .end local v7           #msg:[B
    .end local v18           #parityBitesByte:B
    .end local v19           #stopBitsByte:B
    :goto_2
    move/from16 v0, p4

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mParity:I

    .line 261
    move/from16 v0, p3

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mStopBits:I

    .line 262
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->mDataBits:I

    .line 263
    return-void

    .line 188
    .restart local v19       #stopBitsByte:B
    :pswitch_0
    const/16 v19, 0x0

    goto :goto_0

    .line 189
    :pswitch_1
    const/16 v19, 0x1

    goto :goto_0

    .line 190
    :pswitch_2
    const/16 v19, 0x2

    goto :goto_0

    .line 195
    .restart local v18       #parityBitesByte:B
    :pswitch_3
    const/16 v18, 0x0

    goto :goto_1

    .line 196
    :pswitch_4
    const/16 v18, 0x1

    goto :goto_1

    .line 197
    :pswitch_5
    const/16 v18, 0x2

    goto :goto_1

    .line 198
    :pswitch_6
    const/16 v18, 0x3

    goto :goto_1

    .line 199
    :pswitch_7
    const/16 v18, 0x4

    goto :goto_1

    .line 214
    .end local v18           #parityBitesByte:B
    .end local v19           #stopBitsByte:B
    :cond_0
    invoke-direct/range {p0 .. p1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->convertBaudrate(I)[J

    move-result-object v20

    .line 216
    .local v20, vals:[J
    const/4 v2, 0x1

    aget-wide v16, v20, v2

    .line 217
    .local v16, index:J
    const/4 v2, 0x2

    aget-wide v21, v20, v2

    .line 219
    .local v21, value:J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    move-object v8, v0

    const/16 v9, 0x40

    const/4 v10, 0x3

    move-wide/from16 v0, v21

    long-to-int v0, v0

    move v11, v0

    move-wide/from16 v0, v16

    long-to-int v0, v0

    move v12, v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1388

    invoke-virtual/range {v8 .. v15}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 221
    move/from16 v11, p2

    .line 222
    .local v11, config:I
    packed-switch p4, :pswitch_data_2

    .line 241
    :goto_3
    packed-switch p3, :pswitch_data_3

    .line 257
    :goto_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    move-object v8, v0

    const/16 v9, 0x40

    const/4 v10, 0x4

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1388

    invoke-virtual/range {v8 .. v15}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    goto :goto_2

    .line 224
    :pswitch_8
    or-int/lit8 v11, v11, 0x0

    .line 225
    goto :goto_3

    .line 227
    :pswitch_9
    or-int/lit16 v11, v11, 0x100

    .line 228
    goto :goto_3

    .line 230
    :pswitch_a
    or-int/lit16 v11, v11, 0x200

    .line 231
    goto :goto_3

    .line 233
    :pswitch_b
    or-int/lit16 v11, v11, 0x300

    .line 234
    goto :goto_3

    .line 236
    :pswitch_c
    or-int/lit16 v11, v11, 0x400

    .line 237
    goto :goto_3

    .line 243
    :pswitch_d
    or-int/lit8 v11, v11, 0x0

    .line 244
    goto :goto_4

    .line 246
    :pswitch_e
    or-int/lit16 v11, v11, 0x800

    .line 247
    goto :goto_4

    .line 249
    :pswitch_f
    or-int/lit16 v11, v11, 0x1000

    .line 250
    goto :goto_4

    .line 187
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch

    .line 194
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch

    .line 222
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
    .end packed-switch

    .line 241
    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_d
        :pswitch_f
        :pswitch_e
    .end packed-switch
.end method
