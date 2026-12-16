# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackGeographicMapCellType
extends GeographicMapCellType

const jinterfaces_RaceTrackGeographicMapCellType = " "
const jclassname_RaceTrackGeographicMapCellType = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"
var name = null
var travelCost_pRaceTrackGeographicMapCellType = 0

func jfields_RaceTrackGeographicMapCellType():
    return self

func jinit_RaceTrackGeographicMapCellType_4(name, type, travelCost, reset):
    super.jinit_GeographicMapCellType_2(type, reset)
    self.jfields_RaceTrackGeographicMapCellType()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = name
    self.travelCost_pRaceTrackGeographicMapCellType = travelCost
    return self

func getTravelCost_0():
    return self.travelCost_pRaceTrackGeographicMapCellType

