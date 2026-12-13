# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AllBinaryTiledLayerFactory
extends JObject

const jinterfaces_AllBinaryTiledLayerFactory = " AllBinaryTiledLayerFactoryInterface "
const jclassname_AllBinaryTiledLayerFactory = "org.allbinary.game.layer.AllBinaryTiledLayerFactory"

func jfields_AllBinaryTiledLayerFactory():
    return self

func jinit_AllBinaryTiledLayerFactory_0():
    super.jinit_JObject_0()
    self.jfields_AllBinaryTiledLayerFactory()
    return self

func getInstance_2(raceTrackInfo, raceTrackData):
    var allbinaryTiledLayer = null
    var tiledLayer = TiledLayerFactory.new().jinit_TiledLayerFactory_0().getInstance_1(raceTrackData)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    allbinaryTiledLayer = AllBinaryJ2METiledLayer.new().jinit_AllBinaryJ2METiledLayer_4(raceTrackData.getId_0(), tiledLayer, raceTrackData.getMapArray_0(), J.d_intValue_0(BasicColorFactory.getInstance_0().RED))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    allbinaryTiledLayer.setCells_1(raceTrackData.getMapArray_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return allbinaryTiledLayer

func getMiniInstance_1(raceTrackData):
    var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var tiledLayer = TiledLayerFactory.new().jinit_TiledLayerFactory_0().getMiniInstance_1(raceTrackData)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allbinaryTiledLayer = AllBinaryJ2METiledLayer.new().jinit_AllBinaryJ2METiledLayer_4(smallIntegerSingletonFactory.getAt_1((((int((((int(J.d_intValue_0(raceTrackData.getId_0()) + 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), tiledLayer, raceTrackData.getMapArray_0(), J.d_intValue_0(BasicColorFactory.getInstance_0().RED))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    allbinaryTiledLayer.setCells_1(raceTrackData.getMapArray_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return allbinaryTiledLayer

