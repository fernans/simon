.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;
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
    name = "writeFunction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 708
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 5
    .parameter "arg0"
    .parameter "arg1"

    .prologue
    .line 711
    const-string v2, "FERNANS"

    const-string v3, "writeFunction:call"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 712
    const/4 v1, 0x0

    .line 735
    .local v1, r:Lcom/adobe/fre/FREObject;
    iget-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v2}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$6(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 736
    iget-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v2}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$8(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v2}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$9(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 738
    array-length v2, p2

    if-lez v2, :cond_0

    .line 739
    const/4 v0, -0x1

    .line 741
    .local v0, d:I
    const/4 v2, 0x0

    :try_start_0
    aget-object v2, p2, v2

    invoke-virtual {v2}, Lcom/adobe/fre/FREObject;->getAsInt()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-result v0

    .line 743
    :goto_0
    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 744
    iget-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v2}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$9(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;

    move-result-object v2

    monitor-enter v2

    .line 745
    :try_start_1
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$writeFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$9(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;

    move-result-object v3

    int-to-byte v4, v0

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 744
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 747
    const/4 v2, 0x1

    :try_start_2
    invoke-static {v2}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-result-object v2

    .line 754
    .end local v0           #d:I
    :goto_1
    return-object v2

    .line 744
    .restart local v0       #d:I
    :catchall_0
    move-exception v3

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v3

    .line 747
    :catch_0
    move-exception v2

    .line 753
    .end local v0           #d:I
    :cond_0
    const/4 v2, 0x0

    :try_start_4
    invoke-static {v2}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    move-result-object v1

    :goto_2
    move-object v2, v1

    .line 754
    goto :goto_1

    .line 753
    :catch_1
    move-exception v2

    goto :goto_2

    .line 742
    .restart local v0       #d:I
    :catch_2
    move-exception v2

    goto :goto_0
.end method
