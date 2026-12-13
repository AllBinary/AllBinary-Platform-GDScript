# Generated Code Do Not Modify
# package org.allbinary.content
class_name NotificationUtil
extends JObject

const jinterfaces_NotificationUtil = " "
const jclassname_NotificationUtil = "org.allbinary.content.NotificationUtil"
var notificationManager = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_NotificationUtil()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_NotificationUtil()
    SINGLETON = value
    return value

static var jclinitstate_NotificationUtil = false
static func jclinit_NotificationUtil():
    if jclinitstate_NotificationUtil:
        return
    jclinitstate_NotificationUtil = true
    SINGLETON = NotificationUtil.new().jinit_NotificationUtil_0()

func jfields_NotificationUtil():
    self.notificationManager = ResourceUtil.getInstance_0().getContext_0().getSystemService_1(Context.NOTIFICATION_SERVICE)
    return self

func jinit_NotificationUtil_0():
    jclinit_NotificationUtil()
    super.jinit_JObject_0()
    self.jfields_NotificationUtil()
    return self

static func getInstance_0():
    jclinit_NotificationUtil()
    return NotificationUtil.SINGLETON

func notify_3(command, resource, message):
    var context = ResourceUtil.getInstance_0().getContext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var intent = CommandUriAction.getInstance_0().getIntent_1(command)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var integer = ResourceUtil.getInstance_0().getResourceId_1(resource)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var notification = Notification.new().jinit_Notification_3(J.d_intValue_0(integer), message, System.currentTimeMillis_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pendingIntent = PendingIntent.getActivity_4(context, 0, intent, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    notification.setLatestEventInfo_4(context, command.getLabel_0(), message, pendingIntent)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.notificationManager.notify_2(TsUtil.getInstance_0().hashCode_1(command), notification)
    if JThrowable.any_pending and JThrowable.pending != null: return

