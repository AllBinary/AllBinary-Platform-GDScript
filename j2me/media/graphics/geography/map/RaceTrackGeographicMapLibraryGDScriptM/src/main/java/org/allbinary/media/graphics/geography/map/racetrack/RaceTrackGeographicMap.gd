# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackGeographicMap
extends BaseRaceTrackGeographicMap

const jinterfaces_RaceTrackGeographicMap = " "
const jclassname_RaceTrackGeographicMap = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap"
var customMapGenerator_pRaceTrackGeographicMap = null

func jfields_RaceTrackGeographicMap():
    return self

func jinit_RaceTrackGeographicMap_7(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory):
    super.jinit_BaseRaceTrackGeographicMap_7(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance_2(raceTrackInfo, raceTrackData), BasicGeographicMapFactory.new().jinit_BasicGeographicMapFactory_0().getInstance_5(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    self.jfields_RaceTrackGeographicMap()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.customMapGenerator_pRaceTrackGeographicMap = customMapGeneratorBaseFactory.create_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getCustomMapGenerator_0():
    return self.customMapGenerator_pRaceTrackGeographicMap

func isValid_1(geographicMapCellPosition):
    var customMapArray = self.customMapGenerator_pRaceTrackGeographicMap.getCustomMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (geographicMapCellPosition.getColumn_0() >= J.jlen(customMapArray[0])):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.append_1("Column: ")
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.appendint_1(geographicMapCellPosition.getColumn_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.append_1(" not in: ")
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.appendint_1(J.jlen(customMapArray[0]))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (geographicMapCellPosition.getColumn_0() == J.jlen(customMapArray[0])):
            return true
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    elif (geographicMapCellPosition.getRow_0() > J.jlen(customMapArray)):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.append_1("Row: ")
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.appendint_1(geographicMapCellPosition.getRow_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.append_1(" not in: ")
        if JThrowable.any_pending and JThrowable.pending != null: return false
        stringBuffer.appendint_1(J.jlen(customMapArray))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (geographicMapCellPosition.getRow_0() == J.jlen(customMapArray)):
            return true
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

