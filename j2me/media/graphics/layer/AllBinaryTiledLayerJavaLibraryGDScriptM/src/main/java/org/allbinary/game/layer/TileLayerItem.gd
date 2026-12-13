# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name TileLayerItem
extends ABCustomItem

const jinterfaces_TileLayerItem = " ABCustomItemInterface "
const jclassname_TileLayerItem = "org.allbinary.game.layer.TileLayerItem"
var tiledLayer = null

func jfields_TileLayerItem():
    return self

func jinit_TileLayerItem_6(label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor):
    super.jinit_ABCustomItem_3(label, backgroundBasicColor, foregroundBasicColor)
    self.jfields_TileLayerItem()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tiledLayer = tiledLayer
    return self

func setOwner_1(owner):
    pass

func getMinimumWidth_0():
    return self.tiledLayer.getWidth_0()

func getMinimumHeight_0():
    return self.tiledLayer.getHeight_0()

func getMinContentHeight_0():
    return self.tiledLayer.getHeight_0()

func getMinContentWidth_0():
    return self.tiledLayer.getWidth_0()

func getPrefContentHeight_1(width):
    return self.tiledLayer.getHeight_0()

func getPrefContentWidth_1(height):
    return self.tiledLayer.getWidth_0()

func paintXY_3(graphics, x, y):
    self.tiledLayer.setPosition_3(x, y, self.tiledLayer.getZP_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.tiledLayer.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintUnselected_3(graphics, x, y):
    pass

func getLabel_0():
    return super.getLabel_0()

