# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name AndroidMediaPlayerWrapper
extends BasicPlayer

const jinterfaces_AndroidMediaPlayerWrapper = " "
const jclassname_AndroidMediaPlayerWrapper = "org.allbinary.media.audio.AndroidMediaPlayerWrapper"
var logUtil = null
var mediaPlayer = null
static var NULL_ANDROID_MEDIA_PLAYER_WRAPPER = null
static func jget_NULL_ANDROID_MEDIA_PLAYER_WRAPPER():
    jclinit_AndroidMediaPlayerWrapper()
    return NULL_ANDROID_MEDIA_PLAYER_WRAPPER
static func jset_NULL_ANDROID_MEDIA_PLAYER_WRAPPER(value):
    jclinit_AndroidMediaPlayerWrapper()
    NULL_ANDROID_MEDIA_PLAYER_WRAPPER = value
    return value

static var jclinitstate_AndroidMediaPlayerWrapper = false
static func jclinit_AndroidMediaPlayerWrapper():
    if jclinitstate_AndroidMediaPlayerWrapper:
        return
    jclinitstate_AndroidMediaPlayerWrapper = true
    NULL_ANDROID_MEDIA_PLAYER_WRAPPER = AndroidMediaPlayerWrapper.createPlayerWrapper_0()

func jfields_AndroidMediaPlayerWrapper():
    self.logUtil = LogUtil.getInstance_0()
    self.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER
    return self

static func createPlayerWrapper_0():
    jclinit_AndroidMediaPlayerWrapper()
    while true:
        var jreturnN74046 = AndroidMediaPlayerWrapper.new().jinit_AndroidMediaPlayerWrapper_1(StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN74046
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func jinit_AndroidMediaPlayerWrapper_1(resource):
    jclinit_AndroidMediaPlayerWrapper()
    super.jinit_BasicPlayer_0()
    self.jfields_AndroidMediaPlayerWrapper()
    while true:
        if J.jsame(resource, StringUtil.getInstance_0().EMPTY_STRING):
            pass
        else:
            var resourceUtil = ResourceUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var mediaPlayer = MediaPlayer.create_2(resourceUtil.getContext_0(), J.d_intValue_0(resourceUtil.getResourceId_1(resource)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (mediaPlayer == null):
                JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Failed to create media player for: ").append_1(resource).append_1(" with id: ").append_1(J.d_toString_0(resourceUtil.getResourceId_1(resource))))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            setMediaPlayer_1(mediaPlayer)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.mediaPlayer.setLooping_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(resource)), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setLoopCount_1(count):
    super.setLoopCount_1(count)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not J.jsame(self.mediaPlayer, NullAndroidCanvas.NULL_MEDIA_PLAYER) and (self.mediaPlayer != null)):
        if (count == 0):
            self.mediaPlayer.setLooping_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addPlayerListener_1(playerListener):
    super.addPlayerListener_1(playerListener)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removePlayerListener_1(playerListener):
    super.removePlayerListener_1(playerListener)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getState_0():
    if self.mediaPlayer.isPlaying_0():
        return Player.jget_STARTED()
    else:
        return Player.jget_PREFETCHED()
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func close_0():
    while true:
        self.mediaPlayer.release_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CLOSE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func start_0():
    while true:
        if self.mediaPlayer.isPlaying_0():
            self.mediaPlayer.pause_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.mediaPlayer.seekTo_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.mediaPlayer.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_0():
    while true:
        self.mediaPlayer.stop_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.mediaPlayer.prepare_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.stop_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "stop", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1(event):
    self.logUtil.putF_3((J.jstrs("LineEvent: ") + J.jstrs(event)), self, self.commonStrings.UPDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = self.listenersList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var listener = self.listenersList.objectArray[index]
            listener.playerUpdate_3(self, event, NullUtil.getInstance_0().NULL_OBJECT)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setVolume_2(leftVolume, rightVolume):
    self.mediaPlayer.setVolume_2(J.jtofloat((J.jtofloat(leftVolume)) / 100.0), J.jtofloat((J.jtofloat(rightVolume)) / 100.0))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDuration_0():
    return J.jd2l(self.mediaPlayer.getDuration_0())

func setMediaPlayer_1(mediaPlayer):
    self.mediaPlayer = mediaPlayer

func getMediaPlayer_0():
    return self.mediaPlayer

