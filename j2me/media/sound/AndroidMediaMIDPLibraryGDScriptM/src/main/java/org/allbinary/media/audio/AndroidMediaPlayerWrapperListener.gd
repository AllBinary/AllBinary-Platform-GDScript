# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name AndroidMediaPlayerWrapperListener
extends JObject

const jinterfaces_AndroidMediaPlayerWrapperListener = " "
const jclassname_AndroidMediaPlayerWrapperListener = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener"
var logUtil = null
var commonStrings = null
var androidMediaPlayerWrapper = null
var mOnBufferingUpdateListener = null
var mOnPreparedListener = null
var mOnErrorListener = null
var mOnCompletionListener = null

func jfields_AndroidMediaPlayerWrapperListener():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.androidMediaPlayerWrapper = AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER
    self.mOnBufferingUpdateListener = AndroidMediaPlayerOnBufferingUpdateListener.jnew(self).jinit_AndroidMediaPlayerOnBufferingUpdateListener_1(self)
    self.mOnPreparedListener = AndroidMediaPlayerOnPreparedListener.jnew(self).jinit_AndroidMediaPlayerOnPreparedListener_1(self)
    self.mOnErrorListener = AndroidMediaPlayerOnErrorListener.jnew(self).jinit_AndroidMediaPlayerOnErrorListener_1(self)
    self.mOnCompletionListener = AndroidMediaPlayerOnCompletionListener.jnew(self).jinit_AndroidMediaPlayerOnCompletionListener_1(self)
    return self

func jinit_AndroidMediaPlayerWrapperListener_1(androidMediaPlayerWrapper):
    super.jinit_JObject_0()
    self.jfields_AndroidMediaPlayerWrapperListener()
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.androidMediaPlayerWrapper = androidMediaPlayerWrapper
        var mediaPlayer = androidMediaPlayerWrapper.getMediaPlayer_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        mediaPlayer.setOnCompletionListener_1(self.mOnCompletionListener)
        if JThrowable.any_pending and JThrowable.pending != null: break
        mediaPlayer.setOnBufferingUpdateListener_1(self.mOnBufferingUpdateListener)
        if JThrowable.any_pending and JThrowable.pending != null: break
        mediaPlayer.setOnPreparedListener_1(self.mOnPreparedListener)
        if JThrowable.any_pending and JThrowable.pending != null: break
        mediaPlayer.setOnErrorListener_1(self.mOnErrorListener)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self
class MediaPlayerOnBufferingUpdateListener extends JObject:
    const jinterfaces_MediaPlayerOnBufferingUpdateListener = " OnBufferingUpdateListener "
    const jclassname_MediaPlayerOnBufferingUpdateListener = "org.allbinary.media.audio.MediaPlayerOnBufferingUpdateListener"
    var jouter = null
    static func jnew(o):
        var r = MediaPlayerOnBufferingUpdateListener.new()
        r.jouter = o
        return r
    
    func jfields_MediaPlayerOnBufferingUpdateListener():
        return self
    
    func jinit_MediaPlayerOnBufferingUpdateListener_0():
        super.jinit_JObject_0()
        self.jfields_MediaPlayerOnBufferingUpdateListener()
        return self
    
    func onBufferingUpdate_2(mediaPlayer, i):
        pass
class MediaPlayerOnPreparedListener extends JObject:
    const jinterfaces_MediaPlayerOnPreparedListener = " OnPreparedListener "
    const jclassname_MediaPlayerOnPreparedListener = "org.allbinary.media.audio.MediaPlayerOnPreparedListener"
    var jouter = null
    static func jnew(o):
        var r = MediaPlayerOnPreparedListener.new()
        r.jouter = o
        return r
    
    func jfields_MediaPlayerOnPreparedListener():
        return self
    
    func jinit_MediaPlayerOnPreparedListener_0():
        super.jinit_JObject_0()
        self.jfields_MediaPlayerOnPreparedListener()
        return self
    
    func onPrepared_1(mp):
        pass
class MediaPlayerOnErrorListener extends JObject:
    const jinterfaces_MediaPlayerOnErrorListener = " OnErrorListener "
    const jclassname_MediaPlayerOnErrorListener = "org.allbinary.media.audio.MediaPlayerOnErrorListener"
    var jouter = null
    static func jnew(o):
        var r = MediaPlayerOnErrorListener.new()
        r.jouter = o
        return r
    
    func jfields_MediaPlayerOnErrorListener():
        return self
    
    func jinit_MediaPlayerOnErrorListener_0():
        super.jinit_JObject_0()
        self.jfields_MediaPlayerOnErrorListener()
        return self
    
    func onError_3(mp, what, extra):
        return false
class MediaPlayerOnCompletionListener extends JObject:
    const jinterfaces_MediaPlayerOnCompletionListener = " OnCompletionListener "
    const jclassname_MediaPlayerOnCompletionListener = "org.allbinary.media.audio.MediaPlayerOnCompletionListener"
    var jouter = null
    static func jnew(o):
        var r = MediaPlayerOnCompletionListener.new()
        r.jouter = o
        return r
    
    func jfields_MediaPlayerOnCompletionListener():
        return self
    
    func jinit_MediaPlayerOnCompletionListener_0():
        super.jinit_JObject_0()
        self.jfields_MediaPlayerOnCompletionListener()
        return self
    
    func onCompletion_1(mp):
        pass
class AndroidMediaPlayerOnBufferingUpdateListener extends MediaPlayerOnBufferingUpdateListener:
    const jinterfaces_AndroidMediaPlayerOnBufferingUpdateListener = " "
    const jclassname_AndroidMediaPlayerOnBufferingUpdateListener = "org.allbinary.media.audio.AndroidMediaPlayerOnBufferingUpdateListener"
    # jouter: of the base class
    static func jnew(o):
        var r = AndroidMediaPlayerOnBufferingUpdateListener.new()
        r.jouter = o
        return r
    var ON_BUFFERING_UPDATE = "onBufferingUpdate()"
    var androidMediaPlayerWrapperListener = null
    
    func jfields_AndroidMediaPlayerOnBufferingUpdateListener():
        return self
    
    func jinit_AndroidMediaPlayerOnBufferingUpdateListener_1(androidMediaPlayerWrapperListener):
        super.jinit_MediaPlayerOnBufferingUpdateListener_0()
        self.jfields_AndroidMediaPlayerOnBufferingUpdateListener()
        self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
        return self
    
    func onBufferingUpdate_2(mediaPlayer, i):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Update buffer: ").appendint_1(i).append_1("%")), self, self.ON_BUFFERING_UPDATE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(PlayerListener.jget_DEVICE_UNAVAILABLE())
        if JThrowable.any_pending and JThrowable.pending != null: return
class AndroidMediaPlayerOnPreparedListener extends MediaPlayerOnPreparedListener:
    const jinterfaces_AndroidMediaPlayerOnPreparedListener = " "
    const jclassname_AndroidMediaPlayerOnPreparedListener = "org.allbinary.media.audio.AndroidMediaPlayerOnPreparedListener"
    # jouter: of the base class
    static func jnew(o):
        var r = AndroidMediaPlayerOnPreparedListener.new()
        r.jouter = o
        return r
    var ON_PREPARE = "onPrepare()"
    var androidMediaPlayerWrapperListener = null
    
    func jfields_AndroidMediaPlayerOnPreparedListener():
        return self
    
    func jinit_AndroidMediaPlayerOnPreparedListener_1(androidMediaPlayerWrapperListener):
        super.jinit_MediaPlayerOnPreparedListener_0()
        self.jfields_AndroidMediaPlayerOnPreparedListener()
        self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
        return self
    
    func onPrepared_1(mp):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.putF_3(commonStrings.START, self, self.ON_PREPARE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(PlayerListener.jget_DEVICE_AVAILABLE())
        if JThrowable.any_pending and JThrowable.pending != null: return
class AndroidMediaPlayerOnErrorListener extends MediaPlayerOnErrorListener:
    const jinterfaces_AndroidMediaPlayerOnErrorListener = " "
    const jclassname_AndroidMediaPlayerOnErrorListener = "org.allbinary.media.audio.AndroidMediaPlayerOnErrorListener"
    # jouter: of the base class
    static func jnew(o):
        var r = AndroidMediaPlayerOnErrorListener.new()
        r.jouter = o
        return r
    var ON_ERROR = "onError()"
    var androidMediaPlayerWrapperListener = null
    
    func jfields_AndroidMediaPlayerOnErrorListener():
        return self
    
    func jinit_AndroidMediaPlayerOnErrorListener_1(androidMediaPlayerWrapperListener):
        super.jinit_MediaPlayerOnErrorListener_0()
        self.jfields_AndroidMediaPlayerOnErrorListener()
        self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
        return self
    
    func onError_3(mp, what, extra):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().START_LABEL).append_1("What: ").appendint_1(what).append_1(" Extra: ").appendint_1(extra)), self, self.ON_ERROR)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(PlayerListener.jget_ERROR())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
class AndroidMediaPlayerOnCompletionListener extends MediaPlayerOnCompletionListener:
    const jinterfaces_AndroidMediaPlayerOnCompletionListener = " "
    const jclassname_AndroidMediaPlayerOnCompletionListener = "org.allbinary.media.audio.AndroidMediaPlayerOnCompletionListener"
    # jouter: of the base class
    static func jnew(o):
        var r = AndroidMediaPlayerOnCompletionListener.new()
        r.jouter = o
        return r
    var ON_COMPLETE = "onComplete()"
    var androidMediaPlayerWrapperListener = null
    
    func jfields_AndroidMediaPlayerOnCompletionListener():
        return self
    
    func jinit_AndroidMediaPlayerOnCompletionListener_1(androidMediaPlayerWrapperListener):
        super.jinit_MediaPlayerOnCompletionListener_0()
        self.jfields_AndroidMediaPlayerOnCompletionListener()
        self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
        return self
    
    func onCompletion_1(mp):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.putF_3(commonStrings.START, self, self.ON_COMPLETE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1(PlayerListener.jget_END_OF_MEDIA())
        if JThrowable.any_pending and JThrowable.pending != null: return

