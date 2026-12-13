# Generated Code Do Not Modify
# package org.allbinary.game.layer.item
class_name LayerInterfaceFactoryImageItem
extends ABCustomImageItem

const jinterfaces_LayerInterfaceFactoryImageItem = " "
const jclassname_LayerInterfaceFactoryImageItem = "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem"
var animationArray = null
var layerInterfaceFactoryInterface = null

func jfields_LayerInterfaceFactoryImageItem():
    return self

func jinit_LayerInterfaceFactoryImageItem_7(label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface):
    super.jinit_ABCustomImageItem_6(label, img, layout, altText, basicColor, 0)
    self.jfields_LayerInterfaceFactoryImageItem()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationArray = animationArray
    self.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface
    return self

func getLayerInterfaceFactoryInterface_0():
    return self.layerInterfaceFactoryInterface

func paintXY_3(graphics, x, y):
    super.paintXY_3(graphics, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = J.jlen(self.animationArray)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp1 = index
            if not ((jtemp1 >= 0)): break
            self.animationArray[index].paintXY_3(graphics, x, y)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

