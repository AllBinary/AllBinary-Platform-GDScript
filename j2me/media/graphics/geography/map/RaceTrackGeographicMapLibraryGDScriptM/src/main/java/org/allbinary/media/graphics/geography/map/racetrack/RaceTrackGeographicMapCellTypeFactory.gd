# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackGeographicMapCellTypeFactory
extends GeographicMapCellTypeFactory

const jinterfaces_RaceTrackGeographicMapCellTypeFactory = " "
const jclassname_RaceTrackGeographicMapCellTypeFactory = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory"
var EMPTY_CELL_TYPE = null
var EASY_CELL_TYPE = null
var BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null
var BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null
var TOP_LEFT_TURN_ROAD_CELL_TYPE = null
var TOP_RIGHT_TURN_ROAD_CELL_TYPE = null
var HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null
var VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null
var START_LINE_ROAD_CELL_TYPE = null
var DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null
var FINISH_LINE_ROAD_CELL_TYPE = null
static var instanceC = null
static func jget_instanceC():
    jclinit_RaceTrackGeographicMapCellTypeFactory()
    return instanceC
static func jset_instanceC(value):
    jclinit_RaceTrackGeographicMapCellTypeFactory()
    instanceC = value
    return value

static var jclinitstate_RaceTrackGeographicMapCellTypeFactory = false
static func jclinit_RaceTrackGeographicMapCellTypeFactory():
    if jclinitstate_RaceTrackGeographicMapCellTypeFactory:
        return
    jclinitstate_RaceTrackGeographicMapCellTypeFactory = true
    instanceC = RaceTrackGeographicMapCellTypeFactory.new().jinit_RaceTrackGeographicMapCellTypeFactory_0()

func jfields_RaceTrackGeographicMapCellTypeFactory():
    self.EMPTY_CELL_TYPE = GeographicMapCellType.new().jinit_GeographicMapCellType_2(0, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    self.EASY_CELL_TYPE = self.EMPTY_CELL_TYPE
    self.FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
    return self

static func getInstance_0():
    jclinit_RaceTrackGeographicMapCellTypeFactory()
    return RaceTrackGeographicMapCellTypeFactory.instanceC

func jinit_RaceTrackGeographicMapCellTypeFactory_0():
    jclinit_RaceTrackGeographicMapCellTypeFactory()
    super.jinit_GeographicMapCellTypeFactory_0()
    self.jfields_RaceTrackGeographicMapCellTypeFactory()
    var raceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
    self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
    self.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE
    self.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE
    self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
    self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
    self.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE
    self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
    return self

func getStartType_0():
    return self.START_LINE_ROAD_CELL_TYPE.getType_0()

func getEndType_0():
    return self.FINISH_LINE_ROAD_CELL_TYPE.getType_0()

func getEmptyType_0():
    return self.EMPTY_CELL_TYPE.getType_0()

func isPath_1(cellType):
    if (not J.jsame(cellType, self.EMPTY_CELL_TYPE) and not J.jsame(cellType, self.EASY_CELL_TYPE)):
        return true
    return false

