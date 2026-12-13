# Generated Code Do Not Modify
# package org.allbinary.content
class_name NotificationBuilderAPI23
extends NotificationBuilder

const jinterfaces_NotificationBuilderAPI23 = " "
const jclassname_NotificationBuilderAPI23 = "org.allbinary.content.NotificationBuilderAPI23"

func jfields_NotificationBuilderAPI23():
    return self

func jinit_NotificationBuilderAPI23_0():
    super.jinit_NotificationBuilder_0()
    self.jfields_NotificationBuilderAPI23()
    return self

func build_5(context, command, message, integer, pendingIntent):
    var notification = Notification.Builder.new().jinit_Builder_1(context).setSmallIcon_1(J.d_intValue_0(integer)).setTicker_1(message).setWhen_1(System.currentTimeMillis_0()).setContentTitle_1(command.getLabel_0()).setContentText_1(message).setContentIntent_1(pendingIntent).build_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return notification

