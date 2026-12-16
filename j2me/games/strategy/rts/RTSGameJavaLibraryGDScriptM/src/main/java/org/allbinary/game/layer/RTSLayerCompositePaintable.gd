# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerCompositePaintable
extends Paintable

const jinterfaces_RTSLayerCompositePaintable = " "
const jclassname_RTSLayerCompositePaintable = "org.allbinary.game.layer.RTSLayerCompositePaintable"
var upgradeCost_pRTSLayerCompositePaintable = null
var downGradeCost_pRTSLayerCompositePaintable = null
var UPGRADE_pRTSLayerCompositePaintable = "Up: $"
var DOWNGRADE_pRTSLayerCompositePaintable = "Down: $-"
var upgradableRTSLayerHudPaintable = null

func jfields_RTSLayerCompositePaintable():
    self.upgradeCost_pRTSLayerCompositePaintable = StringUtil.getInstance_0().EMPTY_STRING
    self.downGradeCost_pRTSLayerCompositePaintable = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_RTSLayerCompositePaintable_1(upgradableRTSLayerHudPaintable):
    super.jinit_Paintable_0()
    self.jfields_RTSLayerCompositePaintable()
    self.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable
    return self

func update_1(rtsLayer):
    if rtsLayer.isUpgradeable_0():
        setUpgradeCost_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.UPGRADE_pRTSLayerCompositePaintable).appendint_1(rtsLayer.getUpgradeCost_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setUpgradeCost_1(StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if rtsLayer.isDowngradeable_0():
        setDownGradeCost_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.DOWNGRADE_pRTSLayerCompositePaintable).appendint_1(rtsLayer.getDowngradeCost_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setDownGradeCost_1(StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    graphics.drawString_4(getDownGradeCost_0(), self.upgradableRTSLayerHudPaintable.textX, self.upgradableRTSLayerHudPaintable.costY1, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(getUpgradeCost_0(), self.upgradableRTSLayerHudPaintable.textX, self.upgradableRTSLayerHudPaintable.costY, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setUpgradeCost_1(upgradeCost):
    self.upgradeCost_pRTSLayerCompositePaintable = upgradeCost

func getUpgradeCost_0():
    return self.upgradeCost_pRTSLayerCompositePaintable

func setDownGradeCost_1(downGradeCost):
    self.downGradeCost_pRTSLayerCompositePaintable = downGradeCost

func getDownGradeCost_0():
    return self.downGradeCost_pRTSLayerCompositePaintable

