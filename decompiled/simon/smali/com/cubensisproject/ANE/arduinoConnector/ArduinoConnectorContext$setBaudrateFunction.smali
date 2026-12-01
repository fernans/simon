.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$setBaudrateFunction;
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
    name = "setBaudrateFunction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 637
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$setBaudrateFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 4
    .parameter "arg0"
    .parameter "arg1"

    .prologue
    .line 640
    const/4 v1, 0x0

    .line 641
    .local v1, r:Lcom/adobe/fre/FREObject;
    array-length v2, p2

    if-lez v2, :cond_0

    .line 642
    const/4 v0, -0x1

    .line 644
    .local v0, baudRate:I
    const/4 v2, 0x0

    :try_start_0
    aget-object v2, p2, v2

    invoke-virtual {v2}, Lcom/adobe/fre/FREObject;->getAsInt()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-result v0

    .line 646
    :goto_0
    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 647
    iget-object v2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$setBaudrateFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$setBaudrateFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-virtual {v3, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->setBaudRate(I)I

    move-result v3

    invoke-static {v2, v3}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$4(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;I)V

    .line 648
    const/4 v2, 0x1

    :try_start_1
    invoke-static {v2}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v2

    .line 652
    .end local v0           #baudRate:I
    :goto_1
    return-object v2

    .line 648
    .restart local v0       #baudRate:I
    :catch_0
    move-exception v2

    .line 651
    .end local v0           #baudRate:I
    :cond_0
    const/4 v2, 0x0

    :try_start_2
    invoke-static {v2}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-result-object v1

    :goto_2
    move-object v2, v1

    .line 652
    goto :goto_1

    .line 651
    :catch_1
    move-exception v2

    goto :goto_2

    .line 645
    .restart local v0       #baudRate:I
    :catch_2
    move-exception v2

    goto :goto_0
.end method
