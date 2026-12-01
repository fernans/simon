.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;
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
    name = "readFunction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 758
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 5
    .parameter "arg0"
    .parameter "arg1"

    .prologue
    .line 761
    iget-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v2}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$10(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;

    move-result-object v2

    monitor-enter v2

    .line 762
    :try_start_0
    const-string v3, "FERNANS"

    const-string v4, "readFunction:call"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    const/4 v1, 0x0

    .line 764
    .local v1, r:Lcom/adobe/fre/FREObject;
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$10(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 765
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$10(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 767
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$readFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$10(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0
    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    .line 769
    .local v0, data:B
    :try_start_1
    new-instance v3, Ljava/lang/Byte;

    invoke-direct {v3, v0}, Ljava/lang/Byte;-><init>(B)V

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    invoke-static {v3}, Lcom/adobe/fre/FREObject;->newObject(I)Lcom/adobe/fre/FREObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v1

    .line 773
    .end local v0           #data:B
    :cond_0
    :goto_0
    :try_start_2
    monitor-exit v2

    return-object v1

    .line 761
    .end local v1           #r:Lcom/adobe/fre/FREObject;
    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v3

    .line 770
    .restart local v0       #data:B
    .restart local v1       #r:Lcom/adobe/fre/FREObject;
    :catch_0
    move-exception v3

    goto :goto_0
.end method
