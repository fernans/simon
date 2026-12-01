.class Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$2;
.super Ljava/lang/Object;
.source "ArduinoConnectorContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->_toast(Ljava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

.field private final synthetic val$text:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;Ljava/lang/CharSequence;)V
    .locals 0
    .parameter
    .parameter

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$2;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    iput-object p2, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$2;->val$text:Ljava/lang/CharSequence;

    .line 466
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 470
    iget-object v0, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$2;->this$0:Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;

    invoke-static {v0}, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;->access$1(Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/cubensisproject/ANE/arduinoConnector/ArduinoConnectorContext$2;->val$text:Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 471
    return-void
.end method
