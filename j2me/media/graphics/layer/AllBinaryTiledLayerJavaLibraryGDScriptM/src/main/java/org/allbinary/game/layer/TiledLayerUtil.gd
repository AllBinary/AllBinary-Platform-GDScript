# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name TiledLayerUtil
extends JObject

const jinterfaces_TiledLayerUtil = " "
const jclassname_TiledLayerUtil = "org.allbinary.game.layer.TiledLayerUtil"
static var instance = null
static func jget_instance():
    jclinit_TiledLayerUtil()
    return instance
static func jset_instance(value):
    jclinit_TiledLayerUtil()
    instance = value
    return value

static var jclinitstate_TiledLayerUtil = false
static func jclinit_TiledLayerUtil():
    if jclinitstate_TiledLayerUtil:
        return
    jclinitstate_TiledLayerUtil = true
    instance = TiledLayerUtil.new().jinit_TiledLayerUtil_0()

func jfields_TiledLayerUtil():
    return self

func jinit_TiledLayerUtil_0():
    jclinit_TiledLayerUtil()
    super.jinit_JObject_0()
    self.jfields_TiledLayerUtil()
    return self

static func getInstance_0():
    jclinit_TiledLayerUtil()
    return TiledLayerUtil.instance

func keepOnBorderdMapX_4(terrainTiledLayer, x, width, mapBorderBufferWidth):
    var newX = x
    var maxRight = ((terrainTiledLayer.getWidth_0() - width) - mapBorderBufferWidth)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if ((((int(x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > maxRight):
        newX = maxRight
    if (x < mapBorderBufferWidth):
        newX = mapBorderBufferWidth
    return newX

func keepOnBorderdMapY_4(terrainTiledLayer, y, height, mapBorderBufferHeight):
    var newY = y
    var maxBottom = ((terrainTiledLayer.getHeight_0() - height) - mapBorderBufferHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if ((((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > maxBottom):
        newY = maxBottom
    if (y < mapBorderBufferHeight):
        newY = mapBorderBufferHeight
    return newY

func keepOnMapX_3(terrainTiledLayer, x, width):
    var newX = x
    var maxRight = (terrainTiledLayer.getWidth_0() - width)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (x >= maxRight):
        newX = maxRight
    if (x < 0):
        newX = 0
    return newX

func keepOnMapY_3(terrainTiledLayer, y, height):
    var newY = y
    var maxBottom = (terrainTiledLayer.getHeight_0() - height)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (y >= maxBottom):
        newY = maxBottom
    if (y < 0):
        newY = 0
    return newY

