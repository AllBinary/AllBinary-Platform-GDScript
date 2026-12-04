# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
class_name RaceTrackDropCellPositionGenerator
extends BaseDropCellPositionGenerator

const jinterfaces_RaceTrackDropCellPositionGenerator = " "
const jclassname_RaceTrackDropCellPositionGenerator = "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator"
var list = null
var timeDelayHelper = null
var STRAIGHTAWAY = 4
var raceTrackGeographicMap = null
var raceTrackGeographicMapCellTypeFactory = null
var basicArrayListUtil = null

func jfields_RaceTrackDropCellPositionGenerator():
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.raceTrackGeographicMap = NullRaceTrackGeographicMap.jget_NULL_RACE_TRACK_GEOGRAPHIC_MAP()
    self.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance_0()
    self.basicArrayListUtil = BasicArrayListUtil.getInstance_0()
    return self

func jinit_RaceTrackDropCellPositionGenerator_0():
    super.jinit_BaseDropCellPositionGenerator_0()
    self.jfields_RaceTrackDropCellPositionGenerator()
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(10000)
    if JThrowable.pending != null: return self
    return self

func init_0():
    self.list.clear_0()
    if JThrowable.pending != null: return

func isDropAllowedAt_1(geographicMapCellPosition):
    var raceTrackGeographicMapCellType = self.raceTrackGeographicMap.getCellTypeAt_1(geographicMapCellPosition)
    if JThrowable.pending != null: return false
    var raceTrackGeographicMapCellTypeFactory = self.raceTrackGeographicMapCellTypeFactory
    if (J.jsame(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) or J.jsame(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE)):
        return true
    return false

func update_2(allBinaryGameLayerManager, geographicMapInterface):
    init_0()
    if JThrowable.pending != null: return
    var baseRaceTrackGeographicMap = geographicMapInterface
    self.raceTrackGeographicMap = baseRaceTrackGeographicMap
    self.raceTrackGeographicMapCellTypeFactory = baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
    if JThrowable.pending != null: return
    var roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0()
    if JThrowable.pending != null: return
    var trackedList = roadGeographicMapCellHistory.getTracked_0()
    if JThrowable.pending != null: return
    var geographicMapCellPosition = null
    var lastIndex = J.jint(trackedList.size_0() - 1)
    if JThrowable.pending != null: return
    var total = 0
    var ahead = 0
    if true:
        var index = lastIndex
        while (index > 0):
            geographicMapCellPosition = trackedList.get_1(index)
            if JThrowable.pending != null: return
            total = 0
            ahead = index
            while isDropAllowedAt_1(trackedList.get_1(ahead)):
                total = J.jint(total + 1)
                if (total > self.STRAIGHTAWAY):
                    self.list.add_1(geographicMapCellPosition)
                    if JThrowable.pending != null: return
                    break
                if JThrowable.pending != null: return
                ahead = J.jint(ahead + 1)
                if (ahead > lastIndex):
                    break
            if JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.pending != null: return
    var size = self.list.size_0()
    if JThrowable.pending != null: return
    if true:
        var index = J.jint(size - 1)
        while (index >= 0):
            drop_2(allBinaryGameLayerManager, index)
            if JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.pending != null: return

func processTick_1(allBinaryLayerManager):
    if self.timeDelayHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().startTime):
        var index = self.basicArrayListUtil.getRandomIndex_1(self.list)
        if JThrowable.pending != null: return
        drop_2(allBinaryLayerManager, index)
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return

func drop_2(allBinaryLayerManager, index):
    JThrowable.jraise(Exception.new().jinit_Exception_1(CommonStrings.getInstance_0().NOT_IMPLEMENTED))
    return

