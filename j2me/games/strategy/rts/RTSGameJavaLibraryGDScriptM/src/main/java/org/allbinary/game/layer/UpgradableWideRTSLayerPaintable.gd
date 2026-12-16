# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name UpgradableWideRTSLayerPaintable
extends RTSLayerCompositePaintable

const jinterfaces_UpgradableWideRTSLayerPaintable = " "
const jclassname_UpgradableWideRTSLayerPaintable = "org.allbinary.game.layer.UpgradableWideRTSLayerPaintable"
var cost_pUpgradableWideRTSLayerPaintable = null

func jfields_UpgradableWideRTSLayerPaintable():
    self.cost_pUpgradableWideRTSLayerPaintable = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_UpgradableWideRTSLayerPaintable_1(upgradableRTSLayerHudPaintable):
    super.jinit_RTSLayerCompositePaintable_1(upgradableRTSLayerHudPaintable)
    self.jfields_UpgradableWideRTSLayerPaintable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func update_1(rtsLayer):
    super.update_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCost_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(getUpgradeCost_0()).append_1(CommonSeps.getInstance_0().SPACE).append_1(getDownGradeCost_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    graphics.drawString_4(getCost_0(), self.upgradableRTSLayerHudPaintable.textX, self.upgradableRTSLayerHudPaintable.costY, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setCost_1(cost):
    self.cost_pUpgradableWideRTSLayerPaintable = cost

func getCost_0():
    return self.cost_pUpgradableWideRTSLayerPaintable

