.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$searchForFunction;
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
    name = "searchForFunction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 602
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$searchForFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 6
    .parameter "arg0"
    .parameter "arg1"

    .prologue
    const/4 v5, -0x1

    .line 605
    const/4 v1, 0x0

    .line 606
    .local v1, r:Lcom/adobe/fre/FREObject;
    array-length v3, p2

    const/4 v4, 0x2

    if-le v3, v4, :cond_0

    .line 607
    const/4 v2, -0x1

    .line 608
    .local v2, vendorId:I
    const/4 v0, -0x1

    .line 610
    .local v0, productId:I
    const/4 v3, 0x0

    :try_start_0
    aget-object v3, p2, v3

    invoke-virtual {v3}, Lcom/adobe/fre/FREObject;->getAsInt()I

    move-result v2

    .line 611
    const/4 v3, 0x1

    aget-object v3, p2, v3

    invoke-virtual {v3}, Lcom/adobe/fre/FREObject;->getAsInt()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-result v0

    .line 613
    :goto_0
    if-eq v2, v5, :cond_0

    if-eq v0, v5, :cond_0

    .line 614
    const-string v3, "FERNANS"

    const-string v4, "addVendorProductId: "

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    iget-object v3, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$searchForFunction;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v3, v2, v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$2(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;II)V

    .line 616
    const/4 v3, 0x1

    :try_start_1
    invoke-static {v3}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v3

    .line 620
    .end local v0           #productId:I
    .end local v2           #vendorId:I
    :goto_1
    return-object v3

    .line 616
    .restart local v0       #productId:I
    .restart local v2       #vendorId:I
    :catch_0
    move-exception v3

    .line 619
    .end local v0           #productId:I
    .end local v2           #vendorId:I
    :cond_0
    const/4 v3, 0x0

    :try_start_2
    invoke-static {v3}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-result-object v1

    :goto_2
    move-object v3, v1

    .line 620
    goto :goto_1

    .line 619
    :catch_1
    move-exception v3

    goto :goto_2

    .line 612
    .restart local v0       #productId:I
    .restart local v2       #vendorId:I
    :catch_2
    move-exception v3

    goto :goto_0
.end method
