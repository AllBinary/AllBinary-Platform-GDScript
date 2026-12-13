# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name TiledLayerFactory
extends JObject

const jinterfaces_TiledLayerFactory = " "
const jclassname_TiledLayerFactory = "org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory"

func jfields_TiledLayerFactory():
    return self

func jinit_TiledLayerFactory_0():
    super.jinit_JObject_0()
    self.jfields_TiledLayerFactory()
    return self

func getInstance_1(raceTrackData):
    var mapArray = raceTrackData.getMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return TiledLayer.new().jinit_TiledLayer_5(J.jlen(mapArray[0]), J.jlen(mapArray), raceTrackData.getTileSetImage_0(), raceTrackData.getCellWidth_0(), raceTrackData.getCellHeight_0())

func getMiniInstance_1(raceTrackData):
    var mapArray = raceTrackData.getMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return TiledLayer.new().jinit_TiledLayer_5(J.jlen(mapArray[0]), J.jlen(mapArray), raceTrackData.getMiniTileSetImage_0(), raceTrackData.getMiniCellWidth_0(), raceTrackData.getMiniCellHeight_0())

