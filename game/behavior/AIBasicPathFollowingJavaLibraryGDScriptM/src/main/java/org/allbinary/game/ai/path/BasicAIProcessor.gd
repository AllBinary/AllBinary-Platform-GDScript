# Generated Code Do Not Modify
# package org.allbinary.game.ai.path
class_name BasicAIProcessor
extends JObject

const jinterfaces_BasicAIProcessor = " "
const jclassname_BasicAIProcessor = "org.allbinary.game.ai.path.BasicAIProcessor"
var name_pBasicAIProcessor = null
var geographicMapCellHistory_pBasicAIProcessor = null
var geographicMapCellPositionBasicArrayList_pBasicAIProcessor = null
var geographicMapCellPathHistoryInfo_pBasicAIProcessor = null
var basicAI_pBasicAIProcessor = null
var geographicMapDirectionUtil_pBasicAIProcessor = null

func jfields_BasicAIProcessor():
    self.geographicMapDirectionUtil_pBasicAIProcessor = GeographicMapDirectionUtil.getInstance_0()
    return self

func jinit_BasicAIProcessor_6(name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed):
    super.jinit_JObject_0()
    self.jfields_BasicAIProcessor()
    self.name_pBasicAIProcessor = name
    self.geographicMapCellHistory_pBasicAIProcessor = geographicMapCellHistory
    self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor = chosenPathList
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor = geographicMapCellPathHistoryInfo
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setNewPath_2(geographicMapCellHistory, chosenPathList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicAI_pBasicAIProcessor = BasicDirectionAIHelper.new().jinit_BasicDirectionAIHelper_2(getName_0(), angleInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setNewPath_2(geographicMapCellHistory, chosenPathList):
    setGeographicMapCellHistory_1(geographicMapCellHistory)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor = chosenPathList
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_0():
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor = GeographicMapCellPathHistoryInfo.new().jinit_GeographicMapCellPathHistoryInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor.setPreviousOnPathGeographicMapCellPosition_1(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor.get_1((((int(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor.setNextOnPathGeographicMapCellPosition_1(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor.get_1((((int(self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition):
    var keyDirection = J.jint(-1)
    var goToGeographicMapCellPosition = self.geographicMapCellPathHistoryInfo_pBasicAIProcessor.getNextChosenOnPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var geographicMapDirectionData = self.geographicMapDirectionUtil_pBasicAIProcessor.getDirectionFromCellPositionToAdjacentCellPosition_2(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if J.jsame(geographicMapDirectionData, DirectionFactory.getInstance_0().NOT_BORDERED_WITH):
        geographicMapDirectionData = self.geographicMapDirectionUtil_pBasicAIProcessor.getDirectionFromCellPositionToCellPosition_2(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    keyDirection = self.basicAI_pBasicAIProcessor.getAIKeyPressedFromDirection_1(geographicMapDirectionData)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return keyDirection

func update_0():
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor.setNextUnvisitedOnPathGeographicMapCellPosition_1(getGeographicMapCellHistory_0().getFirstUnvisited_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor.setNextChosenOnPathGeographicMapCellPosition_1(self.geographicMapCellPathHistoryInfo_pBasicAIProcessor.getNextUnvisitedOnPathGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func processAI_2(myManager, currentGeographicMapCellPosition):
    var keyDirection = J.jint(-1)
    if self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor.contains_1(currentGeographicMapCellPosition):
        update_0()
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        keyDirection = goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        self.geographicMapCellPathHistoryInfo_pBasicAIProcessor.setPreviousOnPathGeographicMapCellPosition_1(currentGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    else:
        keyDirection = goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return keyDirection

func getName_0():
    return self.name_pBasicAIProcessor

func setName_1(name):
    self.name_pBasicAIProcessor = name

func getGeographicMapCellPathHistoryInfo_0():
    return self.geographicMapCellPathHistoryInfo_pBasicAIProcessor

func setGeographicMapCellPathHistoryInfo_1(geographicMapCellPathHistoryInfo):
    self.geographicMapCellPathHistoryInfo_pBasicAIProcessor = geographicMapCellPathHistoryInfo

func getGeographicMapCellHistory_0():
    return self.geographicMapCellHistory_pBasicAIProcessor

func setGeographicMapCellHistory_1(geographicMapCellHistory):
    self.geographicMapCellHistory_pBasicAIProcessor = geographicMapCellHistory

