# Generated Code Do Not Modify
# package org.allbinary.game.ai.path
class_name BasicAIProcessor
extends JObject

const jinterfaces_BasicAIProcessor = " "
const jclassname_BasicAIProcessor = "org.allbinary.game.ai.path.BasicAIProcessor"
var name = null
var geographicMapCellHistory = null
var geographicMapCellPositionBasicArrayList = null
var geographicMapCellPathHistoryInfo = null
var basicAI = null
var geographicMapDirectionUtil = null

func jfields_BasicAIProcessor():
    self.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance_0()
    return self

func jinit_BasicAIProcessor_6(name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed):
    super.jinit_JObject_0()
    self.jfields_BasicAIProcessor()
    self.name = name
    self.geographicMapCellHistory = geographicMapCellHistory
    self.geographicMapCellPositionBasicArrayList = chosenPathList
    self.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setNewPath_2(geographicMapCellHistory, chosenPathList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicAI = BasicDirectionAIHelper.new().jinit_BasicDirectionAIHelper_2(getName_0(), angleInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setNewPath_2(geographicMapCellHistory, chosenPathList):
    setGeographicMapCellHistory_1(geographicMapCellHistory)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPositionBasicArrayList = chosenPathList
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_0():
    self.geographicMapCellPathHistoryInfo = GeographicMapCellPathHistoryInfo.new().jinit_GeographicMapCellPathHistoryInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1(self.geographicMapCellPositionBasicArrayList.get_1((((int(self.geographicMapCellPositionBasicArrayList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition_1(self.geographicMapCellPositionBasicArrayList.get_1((((int(self.geographicMapCellPositionBasicArrayList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition):
    var keyDirection = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var goToGeographicMapCellPosition = self.geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var geographicMapDirectionData = self.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if J.jsame(geographicMapDirectionData, DirectionFactory.getInstance_0().NOT_BORDERED_WITH):
        geographicMapDirectionData = self.geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition_2(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    keyDirection = self.basicAI.getAIKeyPressedFromDirection_1(geographicMapDirectionData)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return keyDirection

func update_0():
    self.geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition_1(getGeographicMapCellHistory_0().getFirstUnvisited_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition_1(self.geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func processAI_2(myManager, currentGeographicMapCellPosition):
    var keyDirection = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if self.geographicMapCellPositionBasicArrayList.contains_1(currentGeographicMapCellPosition):
        update_0()
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        keyDirection = goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        self.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1(currentGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    else:
        keyDirection = goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return keyDirection

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

func getGeographicMapCellPathHistoryInfo_0():
    return self.geographicMapCellPathHistoryInfo

func setGeographicMapCellPathHistoryInfo_1(geographicMapCellPathHistoryInfo):
    self.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo

func getGeographicMapCellHistory_0():
    return self.geographicMapCellHistory

func setGeographicMapCellHistory_1(geographicMapCellHistory):
    self.geographicMapCellHistory = geographicMapCellHistory

