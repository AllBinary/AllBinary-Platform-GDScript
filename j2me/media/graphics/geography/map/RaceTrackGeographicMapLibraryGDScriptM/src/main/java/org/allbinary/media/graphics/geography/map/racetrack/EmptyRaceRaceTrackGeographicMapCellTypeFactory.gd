# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name EmptyRaceRaceTrackGeographicMapCellTypeFactory
extends RaceTrackGeographicMapCellTypeFactory

const jinterfaces_EmptyRaceRaceTrackGeographicMapCellTypeFactory = " "
const jclassname_EmptyRaceRaceTrackGeographicMapCellTypeFactory = "org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory"
static var instanceC_EmptyRaceRaceTrackGeographicMapCellTypeFactory = null
static func jget_instanceC():
    jclinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    return instanceC_EmptyRaceRaceTrackGeographicMapCellTypeFactory
static func jset_instanceC(value):
    jclinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    instanceC_EmptyRaceRaceTrackGeographicMapCellTypeFactory = value
    return value

static var jclinitstate_EmptyRaceRaceTrackGeographicMapCellTypeFactory = false
static func jclinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory():
    if jclinitstate_EmptyRaceRaceTrackGeographicMapCellTypeFactory:
        return
    jclinitstate_EmptyRaceRaceTrackGeographicMapCellTypeFactory = true
    instanceC_EmptyRaceRaceTrackGeographicMapCellTypeFactory = EmptyRaceRaceTrackGeographicMapCellTypeFactory.new().jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0()

func jfields_EmptyRaceRaceTrackGeographicMapCellTypeFactory():
    return self

static func getInstance_0():
    jclinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    return EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC_EmptyRaceRaceTrackGeographicMapCellTypeFactory

func jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0():
    jclinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    super.jinit_RaceTrackGeographicMapCellTypeFactory_0()
    self.jfields_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.EMPTY_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4(commonStrings.EMPTY, 0, PathFindingNodeCostInfoData.getInstance_0().MAX_NODE_COST, 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.EASY_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Easy", 19, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.FINISH_LINE_ROAD_CELL_TYPE = self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
    return self

