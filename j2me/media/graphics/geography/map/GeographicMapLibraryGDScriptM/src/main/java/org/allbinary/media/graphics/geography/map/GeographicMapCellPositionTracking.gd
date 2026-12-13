# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellPositionTracking
extends JObject

const jinterfaces_GeographicMapCellPositionTracking = " "
const jclassname_GeographicMapCellPositionTracking = "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking"
var currentGeographicMapCellPosition = null
var previousGeographicMapCellPosition = null
var newGeographicMapCellPosition = null
var currentCellType = null

func jfields_GeographicMapCellPositionTracking():
    self.currentGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    self.newGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    self.currentCellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
    return self

func jinit_GeographicMapCellPositionTracking_0():
    super.jinit_JObject_0()
    self.jfields_GeographicMapCellPositionTracking()
    pass
    return self

func getCurrentOverCellType_1(geographicMap):
    var geographicMapCellPosition = self.currentGeographicMapCellPosition
    if not J.jsame(geographicMapCellPosition, self.previousGeographicMapCellPosition):
        self.currentCellType = geographicMap.getCellTypeAt_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.currentCellType

func updateStart_2(gameCanvasInterface, layer):
    if not J.jsame(gameCanvasInterface, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        var geographicMapCompositeInterface = gameCanvasInterface.getLayerManager_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.newGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2((((int(layer.getXP_0() + layer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(layer.getYP_0() + layer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if not J.jsame(self.newGeographicMapCellPosition, self.currentGeographicMapCellPosition):
            self.currentGeographicMapCellPosition = self.newGeographicMapCellPosition
            return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func updateEnd_0():
    if not J.jsame(self.currentGeographicMapCellPosition, self.previousGeographicMapCellPosition):
        self.previousGeographicMapCellPosition = self.currentGeographicMapCellPosition
        return true
    return false

func getPreviousGeographicMapCellPosition_0():
    return self.previousGeographicMapCellPosition

func getCurrentGeographicMapCellPosition_0():
    return self.currentGeographicMapCellPosition

