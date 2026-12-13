# Generated Code Do Not Modify
# package org.allbinary.game.view
class_name TileLayerPositionIntoViewPosition
extends ViewPosition

const jinterfaces_TileLayerPositionIntoViewPosition = " "
const jclassname_TileLayerPositionIntoViewPosition = "org.allbinary.game.view.TileLayerPositionIntoViewPosition"
var tiledLayer = null

func jfields_TileLayerPositionIntoViewPosition():
    self.tiledLayer = NullLayer.getInstance_0()
    return self

func jinit_TileLayerPositionIntoViewPosition_0():
    super.jinit_ViewPosition_3(0, 0, 0)
    self.jfields_TileLayerPositionIntoViewPosition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getX_0():
    return (super.getX_0() - self.tiledLayer.getXP_0())

func getY_0():
    return (super.getY_0() - self.tiledLayer.getYP_0())

func getZ_0():
    return (super.getZ_0() - self.tiledLayer.getZP_0())

func setTiledLayer_1(tiledLayer):
    self.tiledLayer = tiledLayer

