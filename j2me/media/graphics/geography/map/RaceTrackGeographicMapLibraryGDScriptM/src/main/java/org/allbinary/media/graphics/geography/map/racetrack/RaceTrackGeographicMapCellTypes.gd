# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackGeographicMapCellTypes
extends JObject

const jinterfaces_RaceTrackGeographicMapCellTypes = " "
const jclassname_RaceTrackGeographicMapCellTypes = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes"
var BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null
var BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null
var TOP_LEFT_TURN_ROAD_CELL_TYPE = null
var TOP_RIGHT_TURN_ROAD_CELL_TYPE = null
var HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null
var VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null
var START_LINE_ROAD_CELL_TYPE = null
var DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null
static var instance = null
static func jget_instance():
    jclinit_RaceTrackGeographicMapCellTypes()
    return instance
static func jset_instance(value):
    jclinit_RaceTrackGeographicMapCellTypes()
    instance = value
    return value

static var jclinitstate_RaceTrackGeographicMapCellTypes = false
static func jclinit_RaceTrackGeographicMapCellTypes():
    if jclinitstate_RaceTrackGeographicMapCellTypes:
        return
    jclinitstate_RaceTrackGeographicMapCellTypes = true
    instance = RaceTrackGeographicMapCellTypes.new().jinit_RaceTrackGeographicMapCellTypes_0()

func jfields_RaceTrackGeographicMapCellTypes():
    return self

static func getInstance_0():
    jclinit_RaceTrackGeographicMapCellTypes()
    return RaceTrackGeographicMapCellTypes.instance

func jinit_RaceTrackGeographicMapCellTypes_0():
    jclinit_RaceTrackGeographicMapCellTypes()
    super.jinit_JObject_0()
    self.jfields_RaceTrackGeographicMapCellTypes()
    self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Bottom Left Turn", 1, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Bottom Right Turn", 2, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.TOP_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Top Left Turn", 3, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.TOP_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Top Right Turne", 4, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Horizontal Straight", 5, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Vertical Straight", 6, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.START_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Start Line", 7, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4("Finish Line", 8, 1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

