# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name PCClipWavPlayer
extends BasicPlayer

const jinterfaces_PCClipWavPlayer = " LineListener "
const jclassname_PCClipWavPlayer = "org.allbinary.media.audio.PCClipWavPlayer"
var logUtil = null
var audioInputStream = null
var clip = null

func jfields_PCClipWavPlayer():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PCClipWavPlayer_1(inputStream):
    super.jinit_BasicPlayer_0()
    self.jfields_PCClipWavPlayer()
    var audioInputStream = AudioInputStream.new().jinit_AudioInputStream_3(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(NullUtil.getInstance_0().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMAT, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var clip = NullClip.new().jinit_NullClip_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        audioInputStream = AudioSystem.getAudioInputStream_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        clip = create_1(audioInputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (clip == null):
            self.logUtil.put_4("Clip was null", self, self.commonStrings.CONSTRUCTOR, Exception.new().jinit_Exception_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.audioInputStream = audioInputStream
    self.clip = clip
    return self

func close_0():
    MusicThreadPool.getInstance_0().runTask_1(PCClipWavPlayer.JAnon1.jnew(self).jinit_ARunnable_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return

func close2_0():
    self.clip.drain_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.clip.flush_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.clip.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getContentType_0():
    return StringUtil.getInstance_0().EMPTY_STRING

func start_0():
    MusicThreadPool.getInstance_0().runTask_1(PCClipWavPlayer.JAnon2.jnew(self).jinit_ARunnable_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return

func start2_0():
    self.clip.setFramePosition_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.clip.loop_1(getLoopCount_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.clip.start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func create_1(audioInputStream):
    var clip = AudioSystem.getClip_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    clip.addLineListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    clip.open_1(audioInputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return clip

func stop_0():
    MusicThreadPool.getInstance_0().runTask_1(PCClipWavPlayer.JAnon3.jnew(self).jinit_ARunnable_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop2_0():
    self.clip.stop_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.stop_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getControl_1(controlType):
    return NullControl.new().jinit_NullControl_0()

func getControls_0():
    return J.jnewarray(0, null)

func setVolume_2(leftVolume, rightVolume):
    setVolumeF_1(J.jtofloat((J.jtofloat(leftVolume)) / 100.0))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getVolume_0():
    var masterGainFloatControl = self.clip.getControl_1(FloatControl.Type.MASTER_GAIN)
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
    return J.jtofloat(Math.pow_2(10.0, (masterGainFloatControl.getValue_0() / 20.0)))

func setVolumeF_1(volume):
    if ((volume < 0.0) or (volume > 1.0)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Volume: ") + J.jfloatstr(volume))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var masterGainFloatControl = self.clip.getControl_1(FloatControl.Type.MASTER_GAIN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    masterGainFloatControl.setValue_1(J.jtofloat(20.0 * J.jtofloat(Math.log10_1(volume))))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDuration_0():
    return (self.clip.getMicrosecondLength_0() / 1000)

func update_1(event):
    if J.d_equals_1(event.getType_0(), LineEvent.Type.STOP):
        var size = self.listenersList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < size):
                var listener = self.listenersList.get_1(size)
                if JThrowable.any_pending and JThrowable.pending != null: return
                listener.playerUpdate_3(self, PlayerListener.jget_END_OF_MEDIA(), null)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends ARunnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        while true:
            jouter.close2_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends ARunnable:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func run_0():
        while true:
            jouter.start2_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends ARunnable:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func run_0():
        while true:
            jouter.stop2_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

