# Generated Code Do Not Modify
# package org.allbinary.content
class_name NotificationUtil
extends JObject

const jinterfaces_NotificationUtil = " "
const jclassname_NotificationUtil = "org.allbinary.content.NotificationUtil"
var logUtil = null
var notificationManager = null
var notificationBuilder = null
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
    self.logUtil = LogUtil.getInstance_0()
    self.notificationManager = ResourceUtil.getInstance_0().getContext_0().getSystemService_1(Context.NOTIFICATION_SERVICE)
    return self

static func getInstance_0():
    jclinit_NotificationUtil()
    return NotificationUtil.SINGLETON

func jinit_NotificationUtil_0():
    jclinit_NotificationUtil()
    super.jinit_JObject_0()
    self.jfields_NotificationUtil()
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (SDK_VERSION > 22):
        self.notificationBuilder = NotificationBuilderAPI23.new().jinit_NotificationBuilderAPI23_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.notificationBuilder = NotificationBuilder.NULL_NOTIFICATION_BUILDER
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func notify_3(command, resource, message):
    var context = ResourceUtil.getInstance_0().getContext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var intent = CommandUriAction.getInstance_0().getIntent_1(command)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var integer = ResourceUtil.getInstance_0().getResourceId_1(resource)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var FLAG_IMMUTABLE = J.jint(1 << (26 & 31))
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pendingIntent = PendingIntent.getActivity_4(context, 0, intent, (FLAG_IMMUTABLE if (SDK_VERSION > 22) else 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.notificationBuilder == null):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(commonStrings.EXCEPTION, self, commonStrings.NOT_IMPLEMENTED)
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.notificationBuilder.build_5(context, command, message, integer, pendingIntent)
    if JThrowable.any_pending and JThrowable.pending != null: return

