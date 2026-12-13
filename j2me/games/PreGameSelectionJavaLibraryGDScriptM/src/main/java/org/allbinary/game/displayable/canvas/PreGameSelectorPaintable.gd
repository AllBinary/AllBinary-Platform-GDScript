# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
class_name PreGameSelectorPaintable
extends InitUpdatePaintable

const jinterfaces_PreGameSelectorPaintable = " "
const jclassname_PreGameSelectorPaintable = "org.allbinary.game.displayable.canvas.PreGameSelectorPaintable"
var title = null
var canvasDrawLineString = null
var preGameScrollSelectionForm = null

func jfields_PreGameSelectorPaintable():
    return self

func jinit_PreGameSelectorPaintable_2(title, preGameScrollSelectionForm):
    super.jinit_InitUpdatePaintable_0()
    self.jfields_PreGameSelectorPaintable()
    self.title = title
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.canvasDrawLineString = CanvasDrawLineString.new().jinit_CanvasDrawLineString_2(displayInfo.getLastHalfWidth_0(), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.preGameScrollSelectionForm = preGameScrollSelectionForm
    return self

func update_0():
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasDrawLineString = CanvasDrawLineString.new().jinit_CanvasDrawLineString_2(displayInfo.getLastHalfWidth_0(), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    graphics.setColor_1(J.d_intValue_0(BasicColorFactory.getInstance_0().WHITE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasDrawLineString.paint_3(graphics, self.title, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getPreGameSelectionForm_0().paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPreGameSelectionForm_0():
    return self.preGameScrollSelectionForm

