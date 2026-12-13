# Generated Code Do Not Modify
# package org.allbinary.game.score
class_name BasicHighScoresFactory
extends HighScoresBase

const jinterfaces_BasicHighScoresFactory = " "
const jclassname_BasicHighScoresFactory = "org.allbinary.game.score.BasicHighScoresFactory"
var logUtil = null
var abeClientInformation = null
var softwareInformation = null
var highScoresArray = null
var TOP = "Top"
var SCORES = "Scores"
var PERSONAL_HIGH_SCORES = "Personal Top Scores"
var WORLD_TOP_SCORES = "World Top Scores"
var FETCH = "fetchHighScores"

func jfields_BasicHighScoresFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.highScoresArray = J.jnewarray(2, null)
    return self

func jinit_BasicHighScoresFactory_2(abeClientInformation, softwareInformation):
    super.jinit_HighScoresBase_0()
    self.jfields_BasicHighScoresFactory()
    self.abeClientInformation = abeClientInformation
    self.softwareInformation = softwareInformation
    return self

func fetchHighScores_2(gameInfo, highScoresResultsListener):
    self.logUtil.putF_3("Getting Remote/Local HighScores", self, self.FETCH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    fetchHighScoresPreload_3(gameInfo, highScoresResultsListener, true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fetchHighScoresPreload_3(gameInfo, highScoresResultsListener, preload_):
    SecondaryThreadPool.getInstance_0().runTask_1(BasicHighScoresFactory.JAnon1.jnew(self, gameInfo, preload_, highScoresResultsListener).jinit_ARunnable_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return

func createHighScoresHelper_0():
    return HighScoresHelper2.new().jinit_HighScoresHelper2_0()

static func loaded_1(index2):
    if (index2 >= 0):
        return true
    return false

class JAnon1 extends ARunnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    var gameInfo = null
    var preload_ = null
    var highScoresResultsListener = null
    static func jnew(o, gameInfo, preload_, highScoresResultsListener):
        var r = JAnon1.new()
        r.jouter = o
        r.gameInfo = gameInfo
        r.preload_ = preload_
        r.highScoresResultsListener = highScoresResultsListener
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            logUtil.putF_3(self.commonStrings.START, self, jouter.FETCH)
            if JThrowable.any_pending and JThrowable.pending != null: break
            jouter.highScoresArray[0] = RecordStoreHighScores.getInstance_6(jouter.abeClientInformation, gameInfo, jouter.TOP, jouter.PERSONAL_HIGH_SCORES, jouter.SCORES, ScoreComparator.new().jinit_ScoreComparator_1(true))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameType = gameInfo.getGameType_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameTypeFactory = GameTypeFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameInfo2 = gameInfo
            if (J.jsame(gameType, gameTypeFactory.SINGLE_PLAYER) or J.jsame(gameType, gameTypeFactory.BOT)):
                gameInfo2 = BasicHighScoresGameInfoFactory.getInstance_0().SINGLE_PLAYER_SERVER
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif J.jsame(gameType, gameTypeFactory.MULTI_PLAYER):
                gameInfo2 = BasicHighScoresGameInfoFactory.getInstance_0().MULTI_PLAYER_SERVER
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            jouter.highScoresArray[1] = RemoteHighScores.getInstancePreload_7(jouter.abeClientInformation, jouter.softwareInformation, gameInfo2, jouter.WORLD_TOP_SCORES, jouter.SCORES, BooleanFactory.getInstance_0().FALSE, preload_)
            if JThrowable.any_pending and JThrowable.pending != null: break
            logUtil.putF_3(self.commonStrings.END, self, jouter.FETCH)
            if JThrowable.any_pending and JThrowable.pending != null: break
            LastFetchHighScoresFactory.getInstance_0().highScoresArray = jouter.highScoresArray
            if JThrowable.any_pending and JThrowable.pending != null: break
            highScoresResultsListener.setHighScoresArray_1(jouter.highScoresArray)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(self.commonStrings.EXCEPTION, self, jouter.FETCH, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

