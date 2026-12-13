# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name SimpleGeographicMap
extends JObject

const jinterfaces_SimpleGeographicMap = " "
const jclassname_SimpleGeographicMap = "org.allbinary.media.graphics.geography.map.SimpleGeographicMap"
var commonStrings = null
var id = null
var name = null
var cellTypeIdToGeographicMapCellType = null
var tiledLayer = null
var foregroundBasicColor = null
var backgroundBasicColor = null
var geographicMapCellTypeFactory = null

func jfields_SimpleGeographicMap():
    self.commonStrings = CommonStrings.getInstance_0()
    self.foregroundBasicColor = BasicColorFactory.getInstance_0().NULL_COLOR
    self.backgroundBasicColor = BasicColorFactory.getInstance_0().NULL_COLOR
    self.geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance_0()
    return self

func jinit_SimpleGeographicMap_6(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor):
    super.jinit_JObject_0()
    self.jfields_SimpleGeographicMap()
    self.id = id
    self.name = name
    self.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
    self.tiledLayer = tiledLayer
    setBackgroundBasicColor_1(backgroundBasicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setForegroundBasicColor_1(foregroundBasicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getId_0():
    return self.id

func getName_0():
    return self.name

func reset_0():
    pass

func getAllBinaryTiledLayer_0():
    return self.tiledLayer

func getCellTypeAt_1(cellPosition):
    var i_column = cellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var i_row = cellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cellTypeId = self.tiledLayer.getCell_2(i_column, i_row)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (cellTypeId < 0):
        cellTypeId = self.tiledLayer.getAnimatedTile_1(cellTypeId)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.geographicMapCellTypeFactory.get_1(self.cellTypeIdToGeographicMapCellType[cellTypeId])

func getCellTypeFromMapCellTypeInt_1(cellTypeId):
    return self.cellTypeIdToGeographicMapCellType[cellTypeId]

func getForegroundBasicColor_0():
    return self.foregroundBasicColor

func setForegroundBasicColor_1(foregroundBasicColor):
    self.foregroundBasicColor = foregroundBasicColor

func getBackgroundBasicColor_0():
    return self.backgroundBasicColor

func setBackgroundBasicColor_1(backgroundBasicColor):
    self.backgroundBasicColor = backgroundBasicColor

