# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name CloseLoopRaceTrackGeographicMapCellTypeFactory
extends RaceTrackGeographicMapCellTypeFactory

const jinterfaces_CloseLoopRaceTrackGeographicMapCellTypeFactory = " "
const jclassname_CloseLoopRaceTrackGeographicMapCellTypeFactory = "org.allbinary.media.graphics.geography.map.racetrack.CloseLoopRaceTrackGeographicMapCellTypeFactory"
static var instanceC_CloseLoopRaceTrackGeographicMapCellTypeFactory = null
static func jget_instanceC():
    jclinit_CloseLoopRaceTrackGeographicMapCellTypeFactory()
    return instanceC_CloseLoopRaceTrackGeographicMapCellTypeFactory
static func jset_instanceC(value):
    jclinit_CloseLoopRaceTrackGeographicMapCellTypeFactory()
    instanceC_CloseLoopRaceTrackGeographicMapCellTypeFactory = value
    return value

static var jclinitstate_CloseLoopRaceTrackGeographicMapCellTypeFactory = false
static func jclinit_CloseLoopRaceTrackGeographicMapCellTypeFactory():
    if jclinitstate_CloseLoopRaceTrackGeographicMapCellTypeFactory:
        return
    jclinitstate_CloseLoopRaceTrackGeographicMapCellTypeFactory = true
    instanceC_CloseLoopRaceTrackGeographicMapCellTypeFactory = CloseLoopRaceTrackGeographicMapCellTypeFactory.new().jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0()

func jfields_CloseLoopRaceTrackGeographicMapCellTypeFactory():
    return self

static func getInstance_0():
    jclinit_CloseLoopRaceTrackGeographicMapCellTypeFactory()
    return CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC_CloseLoopRaceTrackGeographicMapCellTypeFactory

func jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0():
    jclinit_CloseLoopRaceTrackGeographicMapCellTypeFactory()
    super.jinit_RaceTrackGeographicMapCellTypeFactory_0()
    self.jfields_CloseLoopRaceTrackGeographicMapCellTypeFactory()
    self.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance_0().EMPTY_CELL_TYPE
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.EASY_CELL_TYPE = self.EMPTY_CELL_TYPE
    self.FINISH_LINE_ROAD_CELL_TYPE = self.START_LINE_ROAD_CELL_TYPE
    return self

