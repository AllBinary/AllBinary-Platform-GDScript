# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name SimpleGeographicMap
extends JObject

const jinterfaces_SimpleGeographicMap = " "
const jclassname_SimpleGeographicMap = "org.allbinary.media.graphics.geography.map.SimpleGeographicMap"
var commonStrings = null
var id_pSimpleGeographicMap = null
var name_pSimpleGeographicMap = null
var cellTypeIdToGeographicMapCellType = null
var tiledLayer_pSimpleGeographicMap = null
var foregroundBasicColor_pSimpleGeographicMap = null
var backgroundBasicColor_pSimpleGeographicMap = null
var geographicMapCellTypeFactory_pSimpleGeographicMap = null

func jfields_SimpleGeographicMap():
    self.commonStrings = CommonStrings.getInstance_0()
    self.foregroundBasicColor_pSimpleGeographicMap = BasicColorFactory.getInstance_0().NULL_COLOR
    self.backgroundBasicColor_pSimpleGeographicMap = BasicColorFactory.getInstance_0().NULL_COLOR
    self.geographicMapCellTypeFactory_pSimpleGeographicMap = GeographicMapCellTypeFactory.getInstance_0()
    return self

func jinit_SimpleGeographicMap_6(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor):
    super.jinit_JObject_0()
    self.jfields_SimpleGeographicMap()
    self.id_pSimpleGeographicMap = id
    self.name_pSimpleGeographicMap = name
    self.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
    self.tiledLayer_pSimpleGeographicMap = tiledLayer
    setBackgroundBasicColor_1(backgroundBasicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setForegroundBasicColor_1(foregroundBasicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getId_0():
    return self.id_pSimpleGeographicMap

func getName_0():
    return self.name_pSimpleGeographicMap

func reset_0():
    pass

func getAllBinaryTiledLayer_0():
    return self.tiledLayer_pSimpleGeographicMap

func getCellTypeAt_1(cellPosition):
    var i_column = cellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_row = cellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cellTypeId = self.tiledLayer_pSimpleGeographicMap.getCell_2(i_column, i_row)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (cellTypeId < 0):
        cellTypeId = self.tiledLayer_pSimpleGeographicMap.getAnimatedTile_1(cellTypeId)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.geographicMapCellTypeFactory_pSimpleGeographicMap.get_1(self.cellTypeIdToGeographicMapCellType[cellTypeId])

func getCellTypeFromMapCellTypeInt_1(cellTypeId):
    return self.cellTypeIdToGeographicMapCellType[cellTypeId]

func getForegroundBasicColor_0():
    return self.foregroundBasicColor_pSimpleGeographicMap

func setForegroundBasicColor_1(foregroundBasicColor):
    self.foregroundBasicColor_pSimpleGeographicMap = foregroundBasicColor

func getBackgroundBasicColor_0():
    return self.backgroundBasicColor_pSimpleGeographicMap

func setBackgroundBasicColor_1(backgroundBasicColor):
    self.backgroundBasicColor_pSimpleGeographicMap = backgroundBasicColor

