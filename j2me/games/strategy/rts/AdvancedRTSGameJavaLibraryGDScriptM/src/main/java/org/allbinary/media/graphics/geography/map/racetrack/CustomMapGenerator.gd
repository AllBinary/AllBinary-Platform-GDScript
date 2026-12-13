# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name CustomMapGenerator
extends CustomMapGeneratorBase

const jinterfaces_CustomMapGenerator = " "
const jclassname_CustomMapGenerator = "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator"
var customMapArray = null
var raceTrackGeographicMap = null
var geographicMapCellTypeFactory = null
var dropCellPositionHistory = null

func jfields_CustomMapGenerator():
    self.dropCellPositionHistory = DropCellPositionHistory.getInstance_0()
    return self

func jinit_CustomMapGenerator_1(raceTrackGeographicMap):
    super.jinit_CustomMapGeneratorBase_0()
    self.jfields_CustomMapGenerator()
    self.raceTrackGeographicMap = raceTrackGeographicMap
    self.geographicMapCellTypeFactory = self.raceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var mapArray = raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size2 = J.jlen(mapArray[0])
    self.customMapArray = J.jnewarray2(J.jlen(mapArray), size2, 0)
    if ((J.jlen(mapArray) != J.jlen(self.customMapArray)) or (J.jlen(mapArray[0]) != J.jlen(self.customMapArray[0]))):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Array Incorrect"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func copyMapIntoCustomMap_0():
    var mapArray = self.raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var startIndex2 = (((int(J.jlen(mapArray[0]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = (((int(J.jlen(mapArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            if true:
                var index2 = startIndex2
                while (index2 >= 0):
                    self.customMapArray[index][index2] = getCustomType_3(index2, index, mapArray[index][index2])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCustomType_3(column, row, currentType):
    var emptyType = self.geographicMapCellTypeFactory.getEmptyType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var geographicMapCellPositionFactory = self.raceTrackGeographicMap.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var cellPosition = geographicMapCellPositionFactory.getAt_2(column, row)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if self.dropCellPositionHistory.isCellPositionWithDrop_1(cellPosition):
        var layer = self.dropCellPositionHistory.getLayerInterface_1(cellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        if J.jsame(layer, AllBinaryLayer.jget_NULL_ALLBINARY_LAYER()):
            return emptyType
        var rtsLayer = layer
        if (not ((rtsLayer.getType_0() == WaypointLayer.getStaticType_0()))):
            return emptyType
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return currentType

func getCustomMapArray_0():
    return self.customMapArray

