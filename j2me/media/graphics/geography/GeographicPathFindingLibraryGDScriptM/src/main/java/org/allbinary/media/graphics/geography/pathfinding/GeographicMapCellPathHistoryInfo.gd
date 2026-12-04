# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
class_name GeographicMapCellPathHistoryInfo
extends JObject

const jinterfaces_GeographicMapCellPathHistoryInfo = " "
const jclassname_GeographicMapCellPathHistoryInfo = "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo"
var previousGeographicMapCellPosition = null
var previousOnPathGeographicMapCellPosition = null
var nextUnvisitedOnPathGeographicMapCellPosition = null
var nextOnPathGeographicMapCellPosition = null
var nextChosenOnPathGeographicMapCellPosition = null

func jfields_GeographicMapCellPathHistoryInfo():
    self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.previousOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.nextUnvisitedOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.nextOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.nextChosenOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    return self

func jinit_GeographicMapCellPathHistoryInfo_0():
    super.jinit_JObject_0()
    self.jfields_GeographicMapCellPathHistoryInfo()
    return self

func getPreviousGeographicMapCellPosition_0():
    return self.previousGeographicMapCellPosition

func setPreviousGeographicMapCellPosition_1(previousGeographicMapCellPosition):
    self.previousGeographicMapCellPosition = previousGeographicMapCellPosition

func getPreviousOnPathGeographicMapCellPosition_0():
    return self.previousOnPathGeographicMapCellPosition

func setPreviousOnPathGeographicMapCellPosition_1(previousOnPathGeographicMapCellPosition):
    self.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition

func getNextUnvisitedOnPathGeographicMapCellPosition_0():
    return self.nextUnvisitedOnPathGeographicMapCellPosition

func setNextUnvisitedOnPathGeographicMapCellPosition_1(nextUnvisitedOnPathGeographicMapCellPosition):
    self.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition

func getNextOnPathGeographicMapCellPosition_0():
    return self.nextOnPathGeographicMapCellPosition

func setNextOnPathGeographicMapCellPosition_1(nextOnPathGeographicMapCellPosition):
    self.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition

func getNextChosenOnPathGeographicMapCellPosition_0():
    return self.nextChosenOnPathGeographicMapCellPosition

func setNextChosenOnPathGeographicMapCellPosition_1(nextChosenOnPathGeographicMapCellPosition):
    self.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition

