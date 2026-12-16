# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name NormalRaceTrackGeographicMapCellTypeFactory
extends RaceTrackGeographicMapCellTypeFactory

const jinterfaces_NormalRaceTrackGeographicMapCellTypeFactory = " "
const jclassname_NormalRaceTrackGeographicMapCellTypeFactory = "org.allbinary.media.graphics.geography.map.racetrack.NormalRaceTrackGeographicMapCellTypeFactory"
static var instanceC_NormalRaceTrackGeographicMapCellTypeFactory = null
static func jget_instanceC():
    jclinit_NormalRaceTrackGeographicMapCellTypeFactory()
    return instanceC_NormalRaceTrackGeographicMapCellTypeFactory
static func jset_instanceC(value):
    jclinit_NormalRaceTrackGeographicMapCellTypeFactory()
    instanceC_NormalRaceTrackGeographicMapCellTypeFactory = value
    return value

static var jclinitstate_NormalRaceTrackGeographicMapCellTypeFactory = false
static func jclinit_NormalRaceTrackGeographicMapCellTypeFactory():
    if jclinitstate_NormalRaceTrackGeographicMapCellTypeFactory:
        return
    jclinitstate_NormalRaceTrackGeographicMapCellTypeFactory = true
    instanceC_NormalRaceTrackGeographicMapCellTypeFactory = NormalRaceTrackGeographicMapCellTypeFactory.new().jinit_NormalRaceTrackGeographicMapCellTypeFactory_0()

func jfields_NormalRaceTrackGeographicMapCellTypeFactory():
    return self

static func getInstance_0():
    jclinit_NormalRaceTrackGeographicMapCellTypeFactory()
    return NormalRaceTrackGeographicMapCellTypeFactory.instanceC_NormalRaceTrackGeographicMapCellTypeFactory

func jinit_NormalRaceTrackGeographicMapCellTypeFactory_0():
    jclinit_NormalRaceTrackGeographicMapCellTypeFactory()
    super.jinit_RaceTrackGeographicMapCellTypeFactory_0()
    self.jfields_NormalRaceTrackGeographicMapCellTypeFactory()
    self.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance_0().EMPTY_CELL_TYPE
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.EASY_CELL_TYPE = self.EMPTY_CELL_TYPE
    self.FINISH_LINE_ROAD_CELL_TYPE = self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
    return self

