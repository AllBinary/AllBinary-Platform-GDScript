# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name AllBinaryMediaManager
extends JObject

const jinterfaces_AllBinaryMediaManager = " "
const jclassname_AllBinaryMediaManager = "org.allbinary.media.audio.AllBinaryMediaManager"
static var THIS = "AllBinaryMediaManagerPC"
static func jget_THIS():
    return THIS
static func jset_THIS(value):
    THIS = value
    return value
static var CREATE_PLAYER = "createPlayer"
static func jget_CREATE_PLAYER():
    return CREATE_PLAYER
static func jset_CREATE_PLAYER(value):
    CREATE_PLAYER = value
    return value

func jfields_AllBinaryMediaManager():
    return self

func jinit_AllBinaryMediaManager_0():
    super.jinit_JObject_0()
    self.jfields_AllBinaryMediaManager()
    pass
    return self

static func isMuted_0():
    return false

static func setMuted_1(aMuted):
    pass

static func update_0():
    return true

static func init_1(soundsFactoryInterface):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonString = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3(commonString.START, AllBinaryMediaManager.THIS, commonString.INIT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Media Manager")
    if JThrowable.any_pending and JThrowable.pending != null: return
    Sounds.new().jinit_Sounds_1(soundsFactoryInterface).init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

static func shutdown_1(soundsFactoryInterface):
    Sounds.new().jinit_Sounds_1(soundsFactoryInterface).stopAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    Sounds.new().jinit_Sounds_1(soundsFactoryInterface).closeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    TsUtil.getInstance_0().gc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

static func createPlayer_1(resource):
    if (((resource != null) and (Manager.jget_TONE_DEVICE_LOCATOR() != null)) and J.s_startsWith_1(resource, Manager.jget_TONE_DEVICE_LOCATOR())):
        return AllBinaryMediaManager.createPlayerFromInputStream_2(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(NullUtil.getInstance_0().NULL_BYTE_ARRAY), AudioContentTypeDataFactory.getInstance_0().MIME_AUDIO_TONE.getName_0())
    elif Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().SOUND):
        while true:
            var inputStream = ResourceUtil.getInstance_0().getResourceAsStream_1(resource)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedInputStream = BufferedInputStream.new().jinit_BufferedInputStream_1(inputStream)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN91790 = PCClipWavPlayer.new().jinit_PCClipWavPlayer_1(bufferedInputStream)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN91790
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var commonString = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonString.EXCEPTION, AllBinaryMediaManager.THIS, AllBinaryMediaManager.CREATE_PLAYER, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return NoPlayer.jget_NO_PLAYER()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        return NoPlayer.jget_NO_PLAYER()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func createPlayerFromInputStream_2(stream, type):
    JThrowable.jraise(MediaException.new().jinit_MediaException_1("No Impl"))
    return J.jnil()

static func playTone_3(frequency, time, volume):
    JThrowable.jraise(MediaException.new().jinit_MediaException_1("No Impl"))
    return

static func isInitialized_0():
    return true

