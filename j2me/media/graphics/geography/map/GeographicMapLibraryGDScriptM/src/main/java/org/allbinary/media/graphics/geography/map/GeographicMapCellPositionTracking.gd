# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellPositionTracking
extends JObject

const jinterfaces_GeographicMapCellPositionTracking = " "
const jclassname_GeographicMapCellPositionTracking = "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking"
var currentGeographicMapCellPosition_pGeographicMapCellPositionTracking = null
var previousGeographicMapCellPosition_pGeographicMapCellPositionTracking = null
var newGeographicMapCellPosition_pGeographicMapCellPositionTracking = null
var currentCellType_pGeographicMapCellPositionTracking = null

func jfields_GeographicMapCellPositionTracking():
    self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.currentCellType_pGeographicMapCellPositionTracking = GeographicMapCellType.jget_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
    return self

func jinit_GeographicMapCellPositionTracking_0():
    super.jinit_JObject_0()
    self.jfields_GeographicMapCellPositionTracking()
    pass
    return self

func getCurrentOverCellType_1(geographicMap):
    var geographicMapCellPosition = self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
    if not J.jsame(geographicMapCellPosition, self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking):
        self.currentCellType_pGeographicMapCellPositionTracking = geographicMap.getCellTypeAt_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.currentCellType_pGeographicMapCellPositionTracking

func updateStart_2(gameCanvasInterface, layer):
    if not J.jsame(gameCanvasInterface, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        var geographicMapCompositeInterface = gameCanvasInterface.getLayerManager_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking = geographicMapInterface.getCellPositionAtXY_2((((int(layer.getXP_0() + layer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(layer.getYP_0() + layer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if not J.jsame(self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking, self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking):
            self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking = self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking
            return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func updateEnd_0():
    if not J.jsame(self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking, self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking):
        self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking = self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
        return true
    return false

func getPreviousGeographicMapCellPosition_0():
    return self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking

func getCurrentGeographicMapCellPosition_0():
    return self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking

