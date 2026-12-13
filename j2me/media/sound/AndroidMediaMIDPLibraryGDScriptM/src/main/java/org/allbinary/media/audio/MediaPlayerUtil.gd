# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name MediaPlayerUtil
extends JObject

const jinterfaces_MediaPlayerUtil = " "
const jclassname_MediaPlayerUtil = "org.allbinary.media.audio.MediaPlayerUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_MediaPlayerUtil()
    return instance
static func jset_instance(value):
    jclinit_MediaPlayerUtil()
    instance = value
    return value

static var jclinitstate_MediaPlayerUtil = false
static func jclinit_MediaPlayerUtil():
    if jclinitstate_MediaPlayerUtil:
        return
    jclinitstate_MediaPlayerUtil = true
    instance = MediaPlayerUtil.new().jinit_MediaPlayerUtil_0()

func jfields_MediaPlayerUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MediaPlayerUtil_0():
    jclinit_MediaPlayerUtil()
    super.jinit_JObject_0()
    self.jfields_MediaPlayerUtil()
    return self

static func getInstance_0():
    jclinit_MediaPlayerUtil()
    return MediaPlayerUtil.instance

func waitForMediaPlayer_1(mediaPlayer):
    var MESSAGE = "Not Stopped Waiting"
    var METHOD_NAME = "wait"
    var index = 0
    while (mediaPlayer.isPlaying_0() and (index < 50)):
        self.logUtil.putF_3(MESSAGE, self, METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThread.sleep_1(100)
        if JThrowable.any_pending and JThrowable.pending != null: return
        index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

