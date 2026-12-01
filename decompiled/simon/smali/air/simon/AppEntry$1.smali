.class Lair/simon/AppEntry$1;
.super Ljava/lang/Object;
.source "AppEntry.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lair/simon/AppEntry;->showDialog(ILjava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lair/simon/AppEntry;


# direct methods
.method constructor <init>(Lair/simon/AppEntry;)V
    .locals 0
    .parameter

    .prologue
    .line 160
    iput-object p1, p0, Lair/simon/AppEntry$1;->this$0:Lair/simon/AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .parameter "dialog"
    .parameter "which"

    .prologue
    .line 162
    iget-object v0, p0, Lair/simon/AppEntry$1;->this$0:Lair/simon/AppEntry;

    invoke-static {v0}, Lair/simon/AppEntry;->access$000(Lair/simon/AppEntry;)V

    .line 163
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 164
    return-void
.end method
