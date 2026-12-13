# Generated Code Do Not Modify
# package org.allbinary.content
class_name NotificationBuilder
extends JObject

const jinterfaces_NotificationBuilder = " "
const jclassname_NotificationBuilder = "org.allbinary.content.NotificationBuilder"
static var NULL_NOTIFICATION_BUILDER = null
static func jget_NULL_NOTIFICATION_BUILDER():
    jclinit_NotificationBuilder()
    return NULL_NOTIFICATION_BUILDER
static func jset_NULL_NOTIFICATION_BUILDER(value):
    jclinit_NotificationBuilder()
    NULL_NOTIFICATION_BUILDER = value
    return value

static var jclinitstate_NotificationBuilder = false
static func jclinit_NotificationBuilder():
    if jclinitstate_NotificationBuilder:
        return
    jclinitstate_NotificationBuilder = true
    NULL_NOTIFICATION_BUILDER = NotificationBuilder.new().jinit_NotificationBuilder_0()

func jfields_NotificationBuilder():
    return self

func jinit_NotificationBuilder_0():
    jclinit_NotificationBuilder()
    super.jinit_JObject_0()
    self.jfields_NotificationBuilder()
    return self

func build_5(context, command, message, integer, pendingIntent):
    return NullParcelable.NULL_PARCELABLE

