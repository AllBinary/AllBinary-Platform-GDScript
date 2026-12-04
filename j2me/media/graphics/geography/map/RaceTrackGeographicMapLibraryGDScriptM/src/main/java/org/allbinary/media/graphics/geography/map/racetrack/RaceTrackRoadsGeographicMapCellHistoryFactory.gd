# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackRoadsGeographicMapCellHistoryFactory
extends JObject

const jinterfaces_RaceTrackRoadsGeographicMapCellHistoryFactory = " "
const jclassname_RaceTrackRoadsGeographicMapCellHistoryFactory = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory"
static var geographicMapCellHistory = null
static func jget_geographicMapCellHistory():
    jclinit_RaceTrackRoadsGeographicMapCellHistoryFactory()
    return geographicMapCellHistory
static func jset_geographicMapCellHistory(value):
    jclinit_RaceTrackRoadsGeographicMapCellHistoryFactory()
    geographicMapCellHistory = value
    return value

static var jclinitstate_RaceTrackRoadsGeographicMapCellHistoryFactory = false
static func jclinit_RaceTrackRoadsGeographicMapCellHistoryFactory():
    if jclinitstate_RaceTrackRoadsGeographicMapCellHistoryFactory:
        return
    jclinitstate_RaceTrackRoadsGeographicMapCellHistoryFactory = true
    geographicMapCellHistory = GeographicMapCellHistory.new().jinit_GeographicMapCellHistory_0()

func jfields_RaceTrackRoadsGeographicMapCellHistoryFactory():
    return self

func jinit_RaceTrackRoadsGeographicMapCellHistoryFactory_0():
    jclinit_RaceTrackRoadsGeographicMapCellHistoryFactory()
    super.jinit_JObject_0()
    self.jfields_RaceTrackRoadsGeographicMapCellHistoryFactory()
    pass
    return self

static func getInstance_0():
    jclinit_RaceTrackRoadsGeographicMapCellHistoryFactory()
    return RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory

