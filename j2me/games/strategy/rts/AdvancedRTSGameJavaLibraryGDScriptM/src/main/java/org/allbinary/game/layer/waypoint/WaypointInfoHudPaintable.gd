# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointInfoHudPaintable
extends SelectionHudPaintable

const jinterfaces_WaypointInfoHudPaintable = " "
const jclassname_WaypointInfoHudPaintable = "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable"
var keyvalueDrawString = null
var rtsLayerP = null
var textLine2Y = 0

func jfields_WaypointInfoHudPaintable():
    self.rtsLayerP = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
    return self

func jinit_WaypointInfoHudPaintable_0():
    super.jinit_SelectionHudPaintable_0()
    self.jfields_WaypointInfoHudPaintable()
    self.keyvalueDrawString = KeyValueDrawString.new().jinit_KeyValueDrawString_2("Owner: ", self.textX)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateMeasurement_1(graphics):
    super.updateMeasurement_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textLine2Y = ((self.y + font.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSelectionInfo_0():
    var rtsLayer = self.rtsLayerP
    setName_1(rtsLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setAnimationInterface_1(rtsLayer.getVerticleBuildAnimationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyvalueDrawString.update_1(rtsLayer.getParentLayer_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRtsLayer_1(rtsLayer):
    self.rtsLayerP = rtsLayer

func getRtsLayer_0():
    return self.rtsLayerP

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyvalueDrawString.paint_2(graphics, self.textLine2Y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getAnimationInterface_0().paintXY_3(graphics, self.imageX, self.y)
    if JThrowable.any_pending and JThrowable.pending != null: return

