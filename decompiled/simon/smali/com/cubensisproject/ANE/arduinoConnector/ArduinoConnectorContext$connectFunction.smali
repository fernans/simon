.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;
.super Ljava/lang/Object;
.source "ArduinoConnectorContext.java"

# interfaces
.implements Lcom/adobe/fre/FREFunction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "connectFunction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 656
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 7
    .parameter "arg0"
    .parameter "arg1"

    .prologue
    const/4 v4, 0x1

    const/4 v6, 0x0

    const-string v5, "FERNANS"

    .line 659
    const-string v3, "FERNANS"

    const-string v3, "connectFunction:call"

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 660
    const/4 v2, 0x0

    .line 661
    .local v2, r:Lcom/adobe/fre/FREObject;
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-virtual {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->init()V

    .line 662
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$5(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbManager;

    move-result-object v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$0(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbDevice;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 663
    const-string v3, "FERNANS"

    const-string v3, "connectFunction : got manager&device"

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    array-length v3, p2

    if-le v3, v4, :cond_0

    .line 665
    const/4 v0, -0x1

    .line 667
    .local v0, baudRate:I
    const/4 v3, 0x1

    :try_start_0
    aget-object v3, p2, v3

    invoke-virtual {v3}, Lcom/adobe/fre/FREObject;->getAsInt()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-result v0

    .line 669
    :goto_0
    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$4(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;I)V

    .line 671
    .end local v0           #baudRate:I
    :cond_0
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$5(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbManager;

    move-result-object v3

    iget-object v4, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v4}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$0(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbDevice;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-virtual {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->conectar()V

    .line 676
    :goto_1
    const/4 v3, 0x1

    :try_start_1
    invoke-static {v3}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v2

    .line 681
    :goto_2
    return-object v2

    .line 673
    :cond_1
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$1(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.cubensisproject.ANE.ArduinoConnector.USB_PERMISSION"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v6, v4, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 674
    .local v1, pi:Landroid/app/PendingIntent;
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$5(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbManager;

    move-result-object v3

    iget-object v4, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$connectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v4}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$0(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbDevice;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/hardware/usb/UsbManager;->requestPermission(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V

    goto :goto_1

    .line 678
    .end local v1           #pi:Landroid/app/PendingIntent;
    :cond_2
    const-string v3, "FERNANS"

    const-string v3, "connectFunction : no manager or device"

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    const/4 v3, 0x0

    :try_start_2
    invoke-static {v3}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-result-object v2

    goto :goto_2

    .line 676
    :catch_0
    move-exception v3

    goto :goto_2

    .line 679
    :catch_1
    move-exception v3

    goto :goto_2

    .line 668
    .restart local v0       #baudRate:I
    :catch_2
    move-exception v3

    goto :goto_0
.end method
