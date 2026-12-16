# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackData
extends JObject

const jinterfaces_RaceTrackData = " "
const jclassname_RaceTrackData = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData"
var tileSetImage_pRaceTrackData = null
var miniTileSetImage_pRaceTrackData = null
var cellWidth_pRaceTrackData = 0
var cellHeight_pRaceTrackData = 0
var miniCellWidth_pRaceTrackData = 0
var miniCellHeight_pRaceTrackData = 0
var mapArray_pRaceTrackData = null
var cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = null
var NO_OVER_PASSES_ARRAY_pRaceTrackData = null
var overPassGeographicMapCellPositionArray_pRaceTrackData = null
var id_pRaceTrackData = null

func jfields_RaceTrackData():
    self.tileSetImage_pRaceTrackData = NullImage.jget_NULL_IMAGE()
    self.miniTileSetImage_pRaceTrackData = NullImage.jget_NULL_IMAGE()
    self.mapArray_pRaceTrackData = NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY
    self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = NullUtil.getInstance_0().NULL_INT_ARRAY
    self.NO_OVER_PASSES_ARRAY_pRaceTrackData = J.jnewarray(0, null)
    self.overPassGeographicMapCellPositionArray_pRaceTrackData = self.NO_OVER_PASSES_ARRAY_pRaceTrackData
    return self

func jinit_RaceTrackData_7(id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray):
    super.jinit_JObject_0()
    self.jfields_RaceTrackData()
    self.id_pRaceTrackData = id
    self.cellWidth_pRaceTrackData = cellWidth
    self.cellHeight_pRaceTrackData = cellHeight
    self.miniCellWidth_pRaceTrackData = miniCellWidth
    self.miniCellHeight_pRaceTrackData = miniCellHeight
    self.mapArray_pRaceTrackData = mapArray
    self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = cellTypeIdToGeographicMapCellTypeArray
    return self

func setMapArray_1(mapArray):
    self.mapArray_pRaceTrackData = mapArray

func getMapArray_0():
    return self.mapArray_pRaceTrackData

func setCellTypeIdToGeographicMapCellTypeArray_1(cellTypeIdToGeographicMapCellTypeArray):
    self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = cellTypeIdToGeographicMapCellTypeArray

func getCellTypeIdToGeographicMapCellTypeArray_0():
    return self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData

func setCellWidth_1(cellWidth):
    self.cellWidth_pRaceTrackData = cellWidth

func getCellWidth_0():
    return self.cellWidth_pRaceTrackData

func setCellHeight_1(cellHeight):
    self.cellHeight_pRaceTrackData = cellHeight

func getCellHeight_0():
    return self.cellHeight_pRaceTrackData

func getOverPassGeographicMapCellPositionArray_0():
    return self.overPassGeographicMapCellPositionArray_pRaceTrackData

func setOverPassGeographicMapCellPositionArray_1(overPassGeographicMapCellPositionArray):
    self.overPassGeographicMapCellPositionArray_pRaceTrackData = overPassGeographicMapCellPositionArray

func getTileSetImage_0():
    return self.tileSetImage_pRaceTrackData

func setTileSetImage_1(tileSetImage):
    self.tileSetImage_pRaceTrackData = tileSetImage

func getMiniTileSetImage_0():
    return self.miniTileSetImage_pRaceTrackData

func setMiniTileSetImage_1(miniTileSetImage):
    self.miniTileSetImage_pRaceTrackData = miniTileSetImage

func getMiniCellWidth_0():
    return self.miniCellWidth_pRaceTrackData

func setMiniCellWidth_1(miniCellWidth):
    self.miniCellWidth_pRaceTrackData = miniCellWidth

func getMiniCellHeight_0():
    return self.miniCellHeight_pRaceTrackData

func setMiniCellHeight_1(miniCellHeight):
    self.miniCellHeight_pRaceTrackData = miniCellHeight

func setId_1(id):
    self.id_pRaceTrackData = id

func getId_0():
    return self.id_pRaceTrackData

