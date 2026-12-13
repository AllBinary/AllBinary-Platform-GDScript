# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name GeographicMapTopViewLayerBehavior
extends TopViewGameLayerBehavior

const jinterfaces_GeographicMapTopViewLayerBehavior = " "
const jclassname_GeographicMapTopViewLayerBehavior = "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior"

func jfields_GeographicMapTopViewLayerBehavior():
    return self

func jinit_GeographicMapTopViewLayerBehavior_1(maxGravityActionIndex):
    super.jinit_TopViewGameLayerBehavior_1(maxGravityActionIndex)
    self.jfields_GeographicMapTopViewLayerBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y):
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

func getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer):
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

func getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer):
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

func gravity_4(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition):
    pass

func left_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer):
    pass

func move_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y):
    return false

func moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y):
    pass

func right_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer):
    pass

func hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray):
    var size = J.jlen(geographicMapInterfaceArray)
    var basicTopViewGeographicMapCellTypeFactory = null
    if true:
        var index = 0
        while (index < size):
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType_1(geographicMapCellTypeArray[index]):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func isOffMap_2(geographicMapInterfaceArray, geographicMapCellTypeArray):
    var size = J.jlen(geographicMapInterfaceArray)
    var basicTopViewGeographicMapCellTypeFactory = null
    if true:
        var index = 0
        while (index < size):
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType_1(geographicMapCellTypeArray[index]):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

