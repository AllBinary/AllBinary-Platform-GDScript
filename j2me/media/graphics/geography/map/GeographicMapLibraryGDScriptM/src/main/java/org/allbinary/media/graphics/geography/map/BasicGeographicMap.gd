# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name BasicGeographicMap
extends SimpleGeographicMap

const jinterfaces_BasicGeographicMap = " GeographicMapInterface "
const jclassname_BasicGeographicMap = "org.allbinary.media.graphics.geography.map.BasicGeographicMap"
var mathUtil_pBasicGeographicMap = null
var geographicMapCellPositionFactory_pBasicGeographicMap = null
var geographicMapCellPositionFactoryInterface_pBasicGeographicMap = null
var geographicMapCellTypeFactory_pBasicGeographicMap = null
static var NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = null
static func jget_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY():
    jclinit_BasicGeographicMap()
    return NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
static func jset_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(value):
    jclinit_BasicGeographicMap()
    NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = value
    return value

static var jclinitstate_BasicGeographicMap = false
static func jclinit_BasicGeographicMap():
    if jclinitstate_BasicGeographicMap:
        return
    jclinitstate_BasicGeographicMap = true
    NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = J.jnewarray(0, null)

func jfields_BasicGeographicMap():
    self.mathUtil_pBasicGeographicMap = MathUtil.getInstance_0()
    return self

func jinit_BasicGeographicMap_9(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory):
    jclinit_BasicGeographicMap()
    super.jinit_SimpleGeographicMap_6(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
    self.jfields_BasicGeographicMap()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap = geographicMapCellPositionFactoryInterface
    self.geographicMapCellPositionFactory_pBasicGeographicMap = geographicMapCellPositionBaseFactory.getInstance_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geographicMapCellTypeFactory_pBasicGeographicMap = geographicMapCellTypeFactory
    return self

func getCellPosition_2(direction, oldGeographicMapCellPosition):
    var jsw0 = direction
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == 0:
            jfall0 = true
            return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2((((int(oldGeographicMapCellPosition.getColumn_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition.getRow_0())
        if jfall0 or jsw0 == 1:
            jfall0 = true
            return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2((((int(oldGeographicMapCellPosition.getColumn_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition.getRow_0())
        if jfall0 or jsw0 == 2:
            jfall0 = true
            return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2(oldGeographicMapCellPosition.getColumn_0(), (((int(oldGeographicMapCellPosition.getRow_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jfall0 or jsw0 == 3:
            jfall0 = true
            return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2(oldGeographicMapCellPosition.getColumn_0(), (((int(oldGeographicMapCellPosition.getRow_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jfall0 or not (jsw0 in [0, 1, 2, 3]):
            jfall0 = true
            JThrowable.jraise(Exception.new().jinit_Exception_1("Only Four Directions"))
            return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getCellPositionNoThrow_2(direction, oldGeographicMapCellPosition):
    var jsw1 = direction
    var jfall1 = false
    while true:
        if jfall1 or jsw1 == 0:
            jfall1 = true
            if ((((int(oldGeographicMapCellPosition.getColumn_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= 0):
                return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2((((int(oldGeographicMapCellPosition.getColumn_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition.getRow_0())
            else:
                return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if jfall1 or jsw1 == 1:
            jfall1 = true
            if ((((int(oldGeographicMapCellPosition.getColumn_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < getAllBinaryTiledLayer_0().getColumns_0()):
                return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2((((int(oldGeographicMapCellPosition.getColumn_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), oldGeographicMapCellPosition.getRow_0())
            else:
                return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if jfall1 or jsw1 == 2:
            jfall1 = true
            if ((((int(oldGeographicMapCellPosition.getRow_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= 0):
                return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2(oldGeographicMapCellPosition.getColumn_0(), (((int(oldGeographicMapCellPosition.getRow_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            else:
                return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if jfall1 or jsw1 == 3:
            jfall1 = true
            if ((((int(oldGeographicMapCellPosition.getRow_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < getAllBinaryTiledLayer_0().getRows_0()):
                return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2(oldGeographicMapCellPosition.getColumn_0(), (((int(oldGeographicMapCellPosition.getRow_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            else:
                return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if jfall1 or not (jsw1 in [0, 1, 2, 3]):
            jfall1 = true
            return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
        break
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isOfFourDirections_2(oldGeographicMapCellPosition, newGeographicMapCellPosition):
    if true:
        var index = 0
        while (index < 4):
            if J.jsame(newGeographicMapCellPosition, getCellPositionNoThrow_2(index, oldGeographicMapCellPosition)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getCellPositionAtXY_2(x, y):
    var allBinaryTiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_column = self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(x, allBinaryTiledLayer.getCellHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_row = self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(y, allBinaryTiledLayer.getCellWidth_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2(i_column, i_row)

func getCellPositionAtXYNoThrow_2(x, y):
    var allBinaryTiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_column = self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(x, allBinaryTiledLayer.getCellHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_row = self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(y, allBinaryTiledLayer.getCellWidth_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((allBinaryTiledLayer.getColumns_0() > i_column) and (allBinaryTiledLayer.getRows_0() > i_row)):
        while true:
            var jreturnN75992 = self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2(i_column, i_row)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN75992
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isOnMap_1(geographicMapCellPosition):
    var allBinaryTiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var i_column = geographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var i_row = geographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((allBinaryTiledLayer.getColumns_0() > i_column) and (allBinaryTiledLayer.getRows_0() > i_row)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getCellPositionAtNoThrow_5(x, y, x2, y2, geographicMapCellPositionList):
    geographicMapCellPositionList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allBinaryTiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_columnMin = self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(x, allBinaryTiledLayer.getCellHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_rowMin = self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(y, allBinaryTiledLayer.getCellWidth_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_columnMax = (((int(self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(x2, allBinaryTiledLayer.getCellHeight_0())) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_rowMax = (((int(self.mathUtil_pBasicGeographicMap.abs_1(J.jdiv(y2, allBinaryTiledLayer.getCellWidth_0())) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var columnIndex = i_columnMin
        while (columnIndex < i_columnMax):
            if true:
                var rowIndex = i_rowMin
                while (rowIndex < i_rowMax):
                    if ((allBinaryTiledLayer.getColumns_0() > columnIndex) and (allBinaryTiledLayer.getRows_0() > rowIndex)):
                        geographicMapCellPositionList.add_1(self.geographicMapCellPositionFactory_pBasicGeographicMap.getAt_2(columnIndex, rowIndex))
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    rowIndex = J.jint(rowIndex + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            columnIndex = J.jint(columnIndex + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPositionList

func getCellPositionsAt_3(layer, currentCellPositionArray, cellPositionArray):
    var hasChanged = false
    var size = J.jlen(cellPositionArray)
    var size2 = J.jlen(cellPositionArray[0])
    var xPortion = J.jdiv(layer.getXP_0(), ((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var yPortion = J.jdiv(layer.getYP_0(), ((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            if true:
                var index2 = 0
                while (index2 < size2):
                    var x = (((int(xPortion * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var y = (((int(yPortion * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    cellPositionArray[index][index2] = getCellPositionAtXY_2(x, y)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if not J.jsame(currentCellPositionArray[index][index2], cellPositionArray[index][index2]):
                        hasChanged = true
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return hasChanged

func getCellTypeAtXY_2(x, y):
    var cellPosition = getCellPositionAtXY_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return getCellTypeAt_1(cellPosition)

func getGeographicMapCellPositionFactory_0():
    return self.geographicMapCellPositionFactory_pBasicGeographicMap

func getGeographicMapCellPositionFactoryInterface_0():
    return self.geographicMapCellPositionFactoryInterface_pBasicGeographicMap

func getGeographicMapCellTypeFactory_0():
    return self.geographicMapCellTypeFactory_pBasicGeographicMap

func getId_0():
    return super.getId_0()

func getName_0():
    return super.getName_0()

func reset_0():
    super.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAllBinaryTiledLayer_0():
    return super.getAllBinaryTiledLayer_0()

func getCellTypeFromMapCellTypeInt_1(cellTypeId):
    return super.getCellTypeFromMapCellTypeInt_1(cellTypeId)

func getCellTypeAt_1(cellPosition):
    return super.getCellTypeAt_1(cellPosition)

func getForegroundBasicColor_0():
    return super.getForegroundBasicColor_0()

func getBackgroundBasicColor_0():
    return super.getBackgroundBasicColor_0()

