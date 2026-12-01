.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$getLastErrorFunction;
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
    name = "getLastErrorFunction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 624
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$getLastErrorFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 4
    .parameter "arg0"
    .parameter "arg1"

    .prologue
    .line 627
    const/4 v0, 0x0

    .line 630
    .local v0, r:Lcom/adobe/fre/FREObject;
    :try_start_0
    const-string v1, "FERNANS"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getLastErrorFunction: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$getLastErrorFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$3(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$getLastErrorFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$3(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/adobe/fre/FREObject;->newObject(Ljava/lang/String;)Lcom/adobe/fre/FREObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 633
    :goto_0
    return-object v0

    .line 632
    :catch_0
    move-exception v1

    goto :goto_0
.end method
