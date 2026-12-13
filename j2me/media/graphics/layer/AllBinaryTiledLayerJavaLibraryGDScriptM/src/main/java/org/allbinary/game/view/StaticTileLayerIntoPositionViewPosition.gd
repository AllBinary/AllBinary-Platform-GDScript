# Generated Code Do Not Modify
# package org.allbinary.game.view
class_name StaticTileLayerIntoPositionViewPosition
extends ViewPosition

const jinterfaces_StaticTileLayerIntoPositionViewPosition = " "
const jclassname_StaticTileLayerIntoPositionViewPosition = "org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition"
static var tiledLayer = null
static func jget_tiledLayer():
    jclinit_StaticTileLayerIntoPositionViewPosition()
    return tiledLayer
static func jset_tiledLayer(value):
    jclinit_StaticTileLayerIntoPositionViewPosition()
    tiledLayer = value
    return value
static var layer = null
static func jget_layer():
    jclinit_StaticTileLayerIntoPositionViewPosition()
    return layer
static func jset_layer(value):
    jclinit_StaticTileLayerIntoPositionViewPosition()
    layer = value
    return value

static var jclinitstate_StaticTileLayerIntoPositionViewPosition = false
static func jclinit_StaticTileLayerIntoPositionViewPosition():
    if jclinitstate_StaticTileLayerIntoPositionViewPosition:
        return
    jclinitstate_StaticTileLayerIntoPositionViewPosition = true
    tiledLayer = NullLayer.getInstance_0()
    layer = AllBinaryLayer.jget_NULL_ALLBINARY_LAYER()

func jfields_StaticTileLayerIntoPositionViewPosition():
    return self

func jinit_StaticTileLayerIntoPositionViewPosition_0():
    jclinit_StaticTileLayerIntoPositionViewPosition()
    super.jinit_ViewPosition_3(0, 0, 0)
    self.jfields_StaticTileLayerIntoPositionViewPosition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getX_0():
    return (super.getX_0() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getXP_0())

func getY_0():
    return (super.getY_0() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getYP_0())

func getZ_0():
    return (super.getZ_0() - StaticTileLayerIntoPositionViewPosition.tiledLayer.getZP_0())

static func setTiledLayer_1(tiledLayer):
    jclinit_StaticTileLayerIntoPositionViewPosition()
    StaticTileLayerIntoPositionViewPosition.tiledLayer = tiledLayer

