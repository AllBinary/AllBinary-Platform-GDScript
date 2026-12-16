# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
class_name ImageMiniMapLayer
extends MiniMapLayer

const jinterfaces_ImageMiniMapLayer = " "
const jclassname_ImageMiniMapLayer = "org.allbinary.game.layer.geographic.map.ImageMiniMapLayer"
var image_pImageMiniMapLayer = null
var anchor_pImageMiniMapLayer = 0

func jfields_ImageMiniMapLayer():
    self.image_pImageMiniMapLayer = NullImage.jget_NULL_IMAGE()
    self.anchor_pImageMiniMapLayer = Anchor.jget_TOP_LEFT()
    return self

func jinit_ImageMiniMapLayer_2(geographicMapInterface, viewPosition):
    super.jinit_MiniMapLayer_2(geographicMapInterface, viewPosition)
    self.jfields_ImageMiniMapLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    var aWidth = self.allBinaryTiledLayer.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aHeight = self.allBinaryTiledLayer.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.image_pImageMiniMapLayer = PaintableToImageUtil.getImage_3(self.allBinaryTiledLayer, aWidth, aHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    graphics.drawImage_4(self.image_pImageMiniMapLayer, self.x, self.y, self.anchor_pImageMiniMapLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    paintDots_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

