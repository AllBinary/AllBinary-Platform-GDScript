# Generated Code Do Not Modify
# package org.allbinary.android
class_name NullAndroidCanvas
extends JObject

const jinterfaces_NullAndroidCanvas = " "
const jclassname_NullAndroidCanvas = "org.allbinary.android.NullAndroidCanvas"
static var NULL_CANVAS = null
static func jget_NULL_CANVAS():
    jclinit_NullAndroidCanvas()
    return NULL_CANVAS
static func jset_NULL_CANVAS(value):
    jclinit_NullAndroidCanvas()
    NULL_CANVAS = value
    return value
static var NULL_MEDIA_PLAYER = null
static func jget_NULL_MEDIA_PLAYER():
    jclinit_NullAndroidCanvas()
    return NULL_MEDIA_PLAYER
static func jset_NULL_MEDIA_PLAYER(value):
    jclinit_NullAndroidCanvas()
    NULL_MEDIA_PLAYER = value
    return value

static var jclinitstate_NullAndroidCanvas = false
static func jclinit_NullAndroidCanvas():
    if jclinitstate_NullAndroidCanvas:
        return
    jclinitstate_NullAndroidCanvas = true
    NULL_CANVAS = Canvas.new().jinit_Canvas_0()
    NULL_MEDIA_PLAYER = MediaPlayer.new().jinit_MediaPlayer_0()

func jfields_NullAndroidCanvas():
    return self

func jinit_NullAndroidCanvas_0():
    jclinit_NullAndroidCanvas()
    super.jinit_JObject_0()
    self.jfields_NullAndroidCanvas()
    return self

