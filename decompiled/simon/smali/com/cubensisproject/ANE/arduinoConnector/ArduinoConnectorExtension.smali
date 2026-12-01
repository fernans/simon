.class public Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorExtension;
.super Ljava/lang/Object;
.source "ArduinoConnectorExtension.java"

# interfaces
.implements Lcom/adobe/fre/FREExtension;


# instance fields
.field private ctx:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorExtension;->ctx:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    .line 6
    return-void
.end method


# virtual methods
.method public createContext(Ljava/lang/String;)Lcom/adobe/fre/FREContext;
    .locals 1
    .parameter "arg0"

    .prologue
    .line 12
    new-instance v0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-direct {v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;-><init>()V

    iput-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorExtension;->ctx:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    .line 13
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorExtension;->ctx:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    return-object v0
.end method

.method public dispose()V
    .locals 0

    .prologue
    .line 18
    return-void
.end method

.method public initialize()V
    .locals 0

    .prologue
    .line 22
    return-void
.end method
