# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerInfoPaintable
extends InitUpdatePaintable

const jinterfaces_RTSLayerInfoPaintable = " "
const jclassname_RTSLayerInfoPaintable = "org.allbinary.game.layer.RTSLayerInfoPaintable"
var initUpdatePaintable = null

func jfields_RTSLayerInfoPaintable():
    self.initUpdatePaintable = NullInitUpdatePaintable.getInstance_0()
    return self

func jinit_RTSLayerInfoPaintable_0():
    super.jinit_InitUpdatePaintable_0()
    self.jfields_RTSLayerInfoPaintable()
    pass
    return self

func update_0():
    self.initUpdatePaintable.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    self.initUpdatePaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateRTSLayerInfoInit_1(hudPaintable):
    self.initUpdatePaintable = hudPaintable

func updateRTSLayerInfoSelection_1(hudPaintable):
    hudPaintable.updateSelectionInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.initUpdatePaintable = hudPaintable

