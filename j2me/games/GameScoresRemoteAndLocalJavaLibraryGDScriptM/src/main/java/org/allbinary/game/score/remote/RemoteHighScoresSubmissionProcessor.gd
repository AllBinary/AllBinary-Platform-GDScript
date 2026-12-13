# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
class_name RemoteHighScoresSubmissionProcessor
extends JObject

const jinterfaces_RemoteHighScoresSubmissionProcessor = " RemoteHighScoresSubmissionProcessorInterface "
const jclassname_RemoteHighScoresSubmissionProcessor = "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor"
var logUtil = null
var commonStrings = null
var noCrypt = null

func jfields_RemoteHighScoresSubmissionProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.noCrypt = NoCrypt.new().jinit_NoCrypt_0()
    return self

func jinit_RemoteHighScoresSubmissionProcessor_0():
    super.jinit_JObject_0()
    self.jfields_RemoteHighScoresSubmissionProcessor()
    pass
    return self

func process_3(remoteHighScores, abeClientInformation, highScore):
    while true:
        self.logUtil.putF_3("Begin Remote HighScores Submission", self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var gameInfoData = GameInfoData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashtable = abeClientInformation.toHashtable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        HashtableUtil.getInstance_0().putAll_2(highScore.getGameInfo_0().toHashtable_0(), hashtable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(RemoteHighScoresData.getInstance_0().CUSTOMER_USER_NAME, "None")
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(RemoteHighScoresData.getInstance_0().DISPLAY_NAME, highScore.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(gameInfoData.SOFTWARE_INFORMATION, J.d_toString_0(remoteHighScores.getSoftwareInformation_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(remoteHighScores.ASCENDING, J.d_toString_0(remoteHighScores.getAscending_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(displayInfoSingleton.ORIENTATION, BooleanFactory.getInstance_0().toStringb_1(displayInfoSingleton.isPortrait_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(RemoteHighScoresData.getInstance_0().GAME_CONFIGURATION, J.d_toString_0(GameConfigurationCentral.getInstance_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashtable.put_2(RemoteHighScoresData.getInstance_0().SCORE, Long.toString_1(highScore.getScore_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if XmlRpcAbeClient.isOnline:
            var resultHashtable = XmlRpcRemoteHighScoresClient.new().jinit_XmlRpcRemoteHighScoresClient_3(abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process").get_2(hashtable, self.noCrypt)
            if JThrowable.any_pending and JThrowable.pending != null: break
            remoteHighScores.update_1(resultHashtable)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

