# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
class_name RemoteHighScoresProcessor
extends JObject

const jinterfaces_RemoteHighScoresProcessor = " RemoteHighScoresProcessorInterface "
const jclassname_RemoteHighScoresProcessor = "org.allbinary.game.score.remote.RemoteHighScoresProcessor"
var logUtil = null
var commonStrings = null
var noCrypt = null

func jfields_RemoteHighScoresProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.noCrypt = NoCrypt.new().jinit_NoCrypt_0()
    return self

func jinit_RemoteHighScoresProcessor_0():
    super.jinit_JObject_0()
    self.jfields_RemoteHighScoresProcessor()
    pass
    return self

func process_3(remoteHighScores, abeClientInformation, gameInfo):
    self.logUtil.putF_3("Begin Remote HighScores Retrieval", self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameInfoData = GameInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var hashtable = abeClientInformation.toHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    HashtableUtil.getInstance_0().putAll_2(gameInfo.toHashtable_0(), hashtable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashtable.put_2(gameInfoData.SOFTWARE_INFORMATION, J.d_toString_0(remoteHighScores.getSoftwareInformation_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashtable.put_2(remoteHighScores.ASCENDING, J.d_toString_0(remoteHighScores.getAscending_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashtable.put_2(displayInfoSingleton.ORIENTATION, BooleanFactory.getInstance_0().toStringb_1(displayInfoSingleton.isPortrait_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashtable.put_2(RemoteHighScoresData.getInstance_0().GAME_CONFIGURATION, J.d_toString_0(GameConfigurationCentral.getInstance_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if XmlRpcAbeClient.isOnline:
        var resultHashtable = XmlRpcRemoteHighScoresClient.new().jinit_XmlRpcRemoteHighScoresClient_3(abeClientInformation, "highscoresservicessl.php", "HighScoresService.process").get_2(hashtable, self.noCrypt)
        if JThrowable.any_pending and JThrowable.pending != null: return
        remoteHighScores.update_1(resultHashtable)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

