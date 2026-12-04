# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackData
extends JObject

const jinterfaces_RaceTrackData = " "
const jclassname_RaceTrackData = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData"
var tileSetImage = null
var miniTileSetImage = null
var cellWidth = 0
var cellHeight = 0
var miniCellWidth = 0
var miniCellHeight = 0
var mapArray = null
var cellTypeIdToGeographicMapCellTypeArray = null
var NO_OVER_PASSES_ARRAY = null
var overPassGeographicMapCellPositionArray = null
var id = null

func jfields_RaceTrackData():
    self.tileSetImage = NullImage.jget_NULL_IMAGE()
    self.miniTileSetImage = NullImage.jget_NULL_IMAGE()
    self.mapArray = NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY
    self.cellTypeIdToGeographicMapCellTypeArray = NullUtil.getInstance_0().NULL_INT_ARRAY
    self.NO_OVER_PASSES_ARRAY = J.jnewarray(0, null)
    self.overPassGeographicMapCellPositionArray = self.NO_OVER_PASSES_ARRAY
    return self

func jinit_RaceTrackData_7(id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray):
    super.jinit_JObject_0()
    self.jfields_RaceTrackData()
    self.id = id
    self.cellWidth = cellWidth
    self.cellHeight = cellHeight
    self.miniCellWidth = miniCellWidth
    self.miniCellHeight = miniCellHeight
    self.mapArray = mapArray
    self.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray
    return self

func setMapArray_1(mapArray):
    self.mapArray = mapArray

func getMapArray_0():
    return self.mapArray

func setCellTypeIdToGeographicMapCellTypeArray_1(cellTypeIdToGeographicMapCellTypeArray):
    self.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray

func getCellTypeIdToGeographicMapCellTypeArray_0():
    return self.cellTypeIdToGeographicMapCellTypeArray

func setCellWidth_1(cellWidth):
    self.cellWidth = cellWidth

func getCellWidth_0():
    return self.cellWidth

func setCellHeight_1(cellHeight):
    self.cellHeight = cellHeight

func getCellHeight_0():
    return self.cellHeight

func getOverPassGeographicMapCellPositionArray_0():
    return self.overPassGeographicMapCellPositionArray

func setOverPassGeographicMapCellPositionArray_1(overPassGeographicMapCellPositionArray):
    self.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray

func getTileSetImage_0():
    return self.tileSetImage

func setTileSetImage_1(tileSetImage):
    self.tileSetImage = tileSetImage

func getMiniTileSetImage_0():
    return self.miniTileSetImage

func setMiniTileSetImage_1(miniTileSetImage):
    self.miniTileSetImage = miniTileSetImage

func getMiniCellWidth_0():
    return self.miniCellWidth

func setMiniCellWidth_1(miniCellWidth):
    self.miniCellWidth = miniCellWidth

func getMiniCellHeight_0():
    return self.miniCellHeight

func setMiniCellHeight_1(miniCellHeight):
    self.miniCellHeight = miniCellHeight

func setId_1(id):
    self.id = id

func getId_0():
    return self.id

