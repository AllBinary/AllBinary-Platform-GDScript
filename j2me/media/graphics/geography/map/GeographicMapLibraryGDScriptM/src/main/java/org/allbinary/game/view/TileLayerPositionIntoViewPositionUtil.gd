# Generated Code Do Not Modify
# package org.allbinary.game.view
class_name TileLayerPositionIntoViewPositionUtil
extends JObject

const jinterfaces_TileLayerPositionIntoViewPositionUtil = " "
const jclassname_TileLayerPositionIntoViewPositionUtil = "org.allbinary.game.view.TileLayerPositionIntoViewPositionUtil"

func jfields_TileLayerPositionIntoViewPositionUtil():
    return self

func jinit_TileLayerPositionIntoViewPositionUtil_0():
    super.jinit_JObject_0()
    self.jfields_TileLayerPositionIntoViewPositionUtil()
    return self

static func init_2(gameCanvasInterface, viewPosition):
    var geographicMapCompositeInterface = gameCanvasInterface.getLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    viewPosition.setTiledLayer_1(tiledLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

