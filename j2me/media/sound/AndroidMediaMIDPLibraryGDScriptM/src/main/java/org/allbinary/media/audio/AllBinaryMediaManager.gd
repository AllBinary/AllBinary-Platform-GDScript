# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name AllBinaryMediaManager
extends JObject

const jinterfaces_AllBinaryMediaManager = " "
const jclassname_AllBinaryMediaManager = "org.allbinary.media.audio.AllBinaryMediaManager"
static var THIS = "AllBinaryMediaManagerAndroid"
static func jget_THIS():
    return THIS
static func jset_THIS(value):
    THIS = value
    return value
static var mostUsedTotal = 0
static func jget_mostUsedTotal():
    return mostUsedTotal
static func jset_mostUsedTotal(value):
    mostUsedTotal = value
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
    AllBinaryMediaManager.shutdown_1(soundsFactoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Media Manager")
    if JThrowable.any_pending and JThrowable.pending != null: return
    TsUtil.getInstance_0().gc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    Sounds.new().jinit_Sounds_1(soundsFactoryInterface).init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3(commonString.END, AllBinaryMediaManager.THIS, commonString.INIT)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func shutdown_1(soundsFactoryInterface):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonString = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3(commonString.START, AllBinaryMediaManager.THIS, "shutdown")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if soundsFactoryInterface.isInitialized_0():
        Sounds.new().jinit_Sounds_1(soundsFactoryInterface).stopAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var soundInterfaceArray = soundsFactoryInterface.getSoundInterfaceArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var player = null
        var player2 = null
        var androidMediaPlayerWrapper = null
        if true:
            var i = 0
            while (i < J.jlen(soundInterfaceArray)):
                if (soundInterfaceArray[i] != null):
                    player = soundInterfaceArray[i].getPlayerP_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (player != null):
                        player2 = (player).getPlayerP_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        if J.jinstanceof(player2, "AndroidMediaPlayerWrapper"):
                            androidMediaPlayerWrapper = player2
                            MediaPlayerUtil.getInstance_0().waitForMediaPlayer_1(androidMediaPlayerWrapper.getMediaPlayer_0())
                            if JThrowable.any_pending and JThrowable.pending != null: return
                        else:
                            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Unknown Property Player: ") + J.jstrs(J.d_getClass_0(player).getName_0()))))
                            return
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Sounds.new().jinit_Sounds_1(soundsFactoryInterface).closeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        TsUtil.getInstance_0().gc_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        soundsFactoryInterface.setInitialized_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        AllBinaryMediaManager.mostUsedTotal = 0
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3(commonString.START, AllBinaryMediaManager.THIS, "shutdown")
    if JThrowable.any_pending and JThrowable.pending != null: return

static func createPlayer_1(resource):
    AllBinaryMediaManager.mostUsedTotal = J.jint(AllBinaryMediaManager.mostUsedTotal + 1)
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().SOUND):
        while true:
            var jreturnN92437 = AndroidMediaPlayerWrapper.new().jinit_AndroidMediaPlayerWrapper_1(resource)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN92437
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4((J.jstrs((J.jstrs("Could not create AndroidMediaPlayerWrapper using NoPlayer at ") + J.jstrs(CommonLabels.getInstance_0().TOTAL_LABEL))) + J.jstr(AllBinaryMediaManager.mostUsedTotal)), AllBinaryMediaManager.THIS, "createPlayer", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return NoPlayer.jget_NO_PLAYER()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        return NoPlayer.jget_NO_PLAYER()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func createPlayerFromInputStream_2(stream, type):
    JThrowable.jraise(MediaException.new().jinit_MediaException_1("No Input Stream Player"))
    return J.jnil()

static func playTone_3(frequency, time, volume):
    JThrowable.jraise(MediaException.new().jinit_MediaException_1("No Tone Player"))
    return

static func isInitialized_0():
    return true

