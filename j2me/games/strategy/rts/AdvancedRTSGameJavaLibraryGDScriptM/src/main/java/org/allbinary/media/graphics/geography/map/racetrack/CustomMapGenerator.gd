# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name CustomMapGenerator
extends CustomMapGeneratorBase

const jinterfaces_CustomMapGenerator = " "
const jclassname_CustomMapGenerator = "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator"
var customMapArray_pCustomMapGenerator = null
var raceTrackGeographicMap_pCustomMapGenerator = null
var geographicMapCellTypeFactory_pCustomMapGenerator = null
var dropCellPositionHistory_pCustomMapGenerator = null

func jfields_CustomMapGenerator():
    self.dropCellPositionHistory_pCustomMapGenerator = DropCellPositionHistory.getInstance_0()
    return self

func jinit_CustomMapGenerator_1(raceTrackGeographicMap):
    super.jinit_CustomMapGeneratorBase_0()
    self.jfields_CustomMapGenerator()
    self.raceTrackGeographicMap_pCustomMapGenerator = raceTrackGeographicMap
    self.geographicMapCellTypeFactory_pCustomMapGenerator = self.raceTrackGeographicMap_pCustomMapGenerator.getGeographicMapCellTypeFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var mapArray = raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size2 = J.jlen(mapArray[0])
    self.customMapArray_pCustomMapGenerator = J.jnewarray2(J.jlen(mapArray), size2, 0)
    if ((J.jlen(mapArray) != J.jlen(self.customMapArray_pCustomMapGenerator)) or (J.jlen(mapArray[0]) != J.jlen(self.customMapArray_pCustomMapGenerator[0]))):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Array Incorrect"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func copyMapIntoCustomMap_0():
    var mapArray = self.raceTrackGeographicMap_pCustomMapGenerator.getRaceTrackData_0().getMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var startIndex2 = (((int(J.jlen(mapArray[0]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = (((int(J.jlen(mapArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            if true:
                var index2 = startIndex2
                while (index2 >= 0):
                    self.customMapArray_pCustomMapGenerator[index][index2] = getCustomType_3(index2, index, mapArray[index][index2])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCustomType_3(column, row, currentType):
    var emptyType = self.geographicMapCellTypeFactory_pCustomMapGenerator.getEmptyType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var geographicMapCellPositionFactory = self.raceTrackGeographicMap_pCustomMapGenerator.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var cellPosition = geographicMapCellPositionFactory.getAt_2(column, row)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if self.dropCellPositionHistory_pCustomMapGenerator.isCellPositionWithDrop_1(cellPosition):
        var layer = self.dropCellPositionHistory_pCustomMapGenerator.getLayerInterface_1(cellPosition)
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
    return self.customMapArray_pCustomMapGenerator

