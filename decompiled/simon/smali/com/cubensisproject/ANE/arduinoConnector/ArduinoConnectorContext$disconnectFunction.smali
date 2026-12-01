.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$disconnectFunction;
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
    name = "disconnectFunction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 685
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$disconnectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 3
    .parameter "arg0"
    .parameter "arg1"

    .prologue
    .line 688
    const-string v1, "FERNANS"

    const-string v2, "disconnectFunction:call"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    const/4 v0, 0x0

    .line 690
    .local v0, r:Lcom/adobe/fre/FREObject;
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$disconnectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$6(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$disconnectFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$7(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V

    .line 691
    :cond_0
    const/4 v1, 0x1

    :try_start_0
    invoke-static {v1}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 692
    :goto_0
    return-object v0

    .line 691
    :catch_0
    move-exception v1

    goto :goto_0
.end method
