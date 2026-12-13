# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name BaseRaceTrackGeographicMap
extends BasicGeographicMap

const jinterfaces_BaseRaceTrackGeographicMap = " RaceTrackGeographicMapInterface "
const jclassname_BaseRaceTrackGeographicMap = "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap"
var logUtil = null
var raceTrackInfo = null
var raceTrackData = null
var miniGeographicMap = null

func jfields_BaseRaceTrackGeographicMap():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BaseRaceTrackGeographicMap_7(raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory):
    super.jinit_BasicGeographicMap_9(raceTrackInfo.getId_0(), raceTrackInfo.getName_0(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), tiledLayer, raceTrackInfo.getForegroundBasicColor_0(), raceTrackInfo.getBackgroundBasicColor_0(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    self.jfields_BaseRaceTrackGeographicMap()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.raceTrackInfo = raceTrackInfo
    self.raceTrackData = raceTrackData
    self.miniGeographicMap = miniGeographicMap
    var miniTiledLayer = self.miniGeographicMap.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(miniTiledLayer.getColumns_0(), getGeographicMapCellPositionFactory_0().getColumns_0()):
        var error = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("RaceTrackMap has incorrect Mini Map columns: ").appendint_1(miniTiledLayer.getColumns_0()).append_1(" != ").appendint_1(getGeographicMapCellPositionFactory_0().getColumns_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(Exception.new().jinit_Exception_1(error))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(miniTiledLayer.getRows_0(), getGeographicMapCellPositionFactory_0().getRows_0()):
        var error = "RaceTrackMap has incorrect Mini Map rows"
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(Exception.new().jinit_Exception_1(error))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getRaceTrackInfo_0():
    return self.raceTrackInfo

func setRaceTrackInfo_1(aRaceTrackInfo):
    self.raceTrackInfo = aRaceTrackInfo

func setMiniBasicGeographicMap_1(miniBasicGeographicMap):
    self.miniGeographicMap = miniBasicGeographicMap

func getMiniBasicGeographicMap_0():
    return self.miniGeographicMap

func getRaceTrackData_0():
    return self.raceTrackData

func setRaceTrackData_1(raceTrackData):
    self.raceTrackData = raceTrackData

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

