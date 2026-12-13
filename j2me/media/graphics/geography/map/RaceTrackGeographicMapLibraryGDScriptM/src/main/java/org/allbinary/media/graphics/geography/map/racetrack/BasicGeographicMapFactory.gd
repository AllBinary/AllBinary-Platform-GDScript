# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name BasicGeographicMapFactory
extends JObject

const jinterfaces_BasicGeographicMapFactory = " "
const jclassname_BasicGeographicMapFactory = "org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory"

func jfields_BasicGeographicMapFactory():
    return self

func jinit_BasicGeographicMapFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasicGeographicMapFactory()
    return self

func getInstance_5(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory):
    return BasicGeographicMap.new().jinit_BasicGeographicMap_9(SmallIntegerSingletonFactory.getInstance_0().getAt_1((((int((((int(J.d_intValue_0(raceTrackInfo.getId_0()) + 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), raceTrackInfo.getName_0(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), tiledLayerFactoryInterface.getMiniInstance_1(raceTrackData), BasicColorFactory.getInstance_0().CLEAR_COLOR, BasicColorFactory.getInstance_0().CLEAR_COLOR, geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory.new().jinit_GeographicMapCellPositionBaseFactory_0(), geographicMapCellTypeFactory)

