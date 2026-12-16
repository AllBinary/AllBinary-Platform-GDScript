# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
class_name LapWidget
extends BasicHud

const jinterfaces_LapWidget = " "
const jclassname_LapWidget = "org.allbinary.game.layer.hud.basic.LapWidget"
var LAP_STR_pLapWidget = "Lap "
var OF_STR_pLapWidget = " of "
var string_pLapWidget = null

func jfields_LapWidget():
    self.string_pLapWidget = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_LapWidget_3(location, direction, basicColor):
    super.jinit_BasicHud_4(location, direction, 2, basicColor)
    self.jfields_LapWidget()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.updateMaxHeight = 15
    self.updateMaxWidth = 40
    return self

func update_1(lapInfo):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.LAP_STR_pLapWidget)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(lapInfo.getCurrentLap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.OF_STR_pLapWidget)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(lapInfo.getTotalLaps_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.string_pLapWidget = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paintString_2(graphics, self.string_pLapWidget)
    if JThrowable.any_pending and JThrowable.pending != null: return

