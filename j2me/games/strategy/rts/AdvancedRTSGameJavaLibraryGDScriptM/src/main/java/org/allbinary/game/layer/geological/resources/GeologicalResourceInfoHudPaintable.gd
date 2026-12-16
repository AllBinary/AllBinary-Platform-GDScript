# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalResourceInfoHudPaintable
extends WaypointInfoHudPaintable

const jinterfaces_GeologicalResourceInfoHudPaintable = " "
const jclassname_GeologicalResourceInfoHudPaintable = "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintable"
var keyvalueDrawString_pGeologicalResourceInfoHudPaintable = null
var fontHeight_pGeologicalResourceInfoHudPaintable = 0
static var RESOURCES = "Resources: "
static func jget_RESOURCES():
    return RESOURCES
static func jset_RESOURCES(value):
    RESOURCES = value
    return value

func jfields_GeologicalResourceInfoHudPaintable():
    return self

func jinit_GeologicalResourceInfoHudPaintable_0():
    super.jinit_WaypointInfoHudPaintable_0()
    self.jfields_GeologicalResourceInfoHudPaintable()
    self.keyvalueDrawString_pGeologicalResourceInfoHudPaintable = KeyValueDrawCharArray.new().jinit_KeyValueDrawCharArray_2(GeologicalResourceInfoHudPaintable.RESOURCES, self.textX)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateMeasurement_1(graphics):
    super.updateMeasurement_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fontHeight_pGeologicalResourceInfoHudPaintable = ((((int(2 * font.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSelectionInfo_0():
    super.updateSelectionInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rtsLayer = self.rtsLayerP
    var list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var total = 0
    if true:
        var index = list.size_0()
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= 0)): break
            var geographicMapCellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            total = (((int(total + geographicMapCellPosition.getGeologicalResource_0().getTotal_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyvalueDrawString_pGeologicalResourceInfoHudPaintable.update_2(getPrimitiveLongUtil_0().getCharArray_1(total), getPrimitiveLongUtil_0().getCurrentTotalDigits_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyvalueDrawString_pGeologicalResourceInfoHudPaintable.paint_2(graphics, ((self.y + self.fontHeight_pGeologicalResourceInfoHudPaintable)))
    if JThrowable.any_pending and JThrowable.pending != null: return

