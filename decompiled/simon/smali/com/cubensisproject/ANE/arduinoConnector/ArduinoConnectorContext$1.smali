.class Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$1;
.super Landroid/content/BroadcastReceiver;
.source "ArduinoConnectorContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;


# direct methods
.method constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)V
    .locals 0
    .parameter

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$1;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    .line 440
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .parameter "context"
    .parameter "intent"

    .prologue
    .line 442
    const-string v1, "FERNANS"

    const-string v2, "BroadcastReceiver:onReceive"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 444
    .local v0, action:Ljava/lang/String;
    const-string v1, "com.cubensisproject.ANE.ArduinoConnector.USB_PERMISSION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 445
    monitor-enter p0

    .line 446
    :try_start_0
    const-string v1, "permission"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 447
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$1;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$0(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/hardware/usb/UsbDevice;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$1;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-virtual {v1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->conectar()V

    .line 445
    :cond_0
    :goto_0
    monitor-exit p0

    .line 453
    :cond_1
    return-void

    .line 449
    :cond_2
    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$1;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v1}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$1(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "USB Permission Denied"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 445
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
