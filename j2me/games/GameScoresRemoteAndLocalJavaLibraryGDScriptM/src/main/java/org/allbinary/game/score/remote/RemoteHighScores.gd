# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
class_name RemoteHighScores
extends HighScores

const jinterfaces_RemoteHighScores = " "
const jclassname_RemoteHighScores = "org.allbinary.game.score.remote.RemoteHighScores"
var logUtil = null
var enumerationUtil = null
var abeClientInformation = null
var softwareInformation = null
var ascending = null
var ASCENDING = "ASCENDING"
static var hashTable = null
static func jget_hashTable():
    jclinit_RemoteHighScores()
    return hashTable
static func jset_hashTable(value):
    jclinit_RemoteHighScores()
    hashTable = value
    return value

static var jclinitstate_RemoteHighScores = false
static func jclinit_RemoteHighScores():
    if jclinitstate_RemoteHighScores:
        return
    jclinitstate_RemoteHighScores = true
    hashTable = StdUtil.getInstance_0().createHashtable_0()

func jfields_RemoteHighScores():
    self.logUtil = LogUtil.getInstance_0()
    self.enumerationUtil = EnumerationUtil.getInstance_0()
    return self

func jinit_RemoteHighScores_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, ascending, preload_):
    jclinit_RemoteHighScores()
    super.jinit_HighScores_3(J.d_toString_0(gameInfo), heading, columnTwoHeading)
    self.jfields_RemoteHighScores()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abeClientInformation = abeClientInformation
    self.softwareInformation = softwareInformation
    setAscending_1(ascending)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if preload_:
        RemoteHighScoresProcessorFactory.getInstance_0().process_3(self, self.abeClientInformation, gameInfo)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_6(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending):
    jclinit_RemoteHighScores()
    return RemoteHighScores.getInstancePreload_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, true)

static func getInstancePreload_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload_):
    jclinit_RemoteHighScores()
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var highScores = RemoteHighScores.hashTable.get_1(gameInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (highScores == null):
            highScores = RemoteHighScores.new().jinit_RemoteHighScores_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload_)
            if JThrowable.any_pending and JThrowable.pending != null: break
            RemoteHighScores.hashTable.put_2(gameInfo, highScores)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return highScores
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        logUtil.put_4(commonStrings.EXCEPTION, RemoteErrorHighScoresSingletonFactory.getInstance_0(), commonStrings.GET_INSTANCE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return RemoteErrorHighScoresSingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addHighScore_1(newHighScore):
    RemoteHighScoresSubmissionProcessorFactory.getInstance_0().process_3(self, self.abeClientInformation, newHighScore)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1(hashtable):
    getList_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector = hashtable.get_1(RemoteHighScoresData.getInstance_0().HIGH_SCORES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (vector != null):
        var size = vector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < size):
                var highScoreVector = vector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var displayName = highScoreVector.get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var score = highScoreVector.get_1(1)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var longScore = Long.parseLong_1(score)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var highScore = HighScore.new().jinit_HighScore_4((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), displayName, null, longScore)
                if JThrowable.any_pending and JThrowable.pending != null: return
                getList_0().add_1(highScore)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var NEXT_ELEMENT = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().NEXT).append_1("Element: "))
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var enumeration = hashtable.elements_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var nextElement = null
        while self.enumerationUtil.hasMoreElements_1(enumeration):
            nextElement = self.enumerationUtil.nextElement_1(enumeration)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs(NEXT_ELEMENT) + J.jstr(nextElement)), self, commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAscending_1(ascending):
    self.ascending = ascending

func getAscending_0():
    return self.ascending

func getSoftwareInformation_0():
    return self.softwareInformation

