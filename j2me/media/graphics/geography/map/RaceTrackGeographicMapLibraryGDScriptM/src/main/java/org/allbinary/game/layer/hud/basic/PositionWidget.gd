# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
class_name PositionWidget
extends BasicHud

const jinterfaces_PositionWidget = " "
const jclassname_PositionWidget = "org.allbinary.game.layer.hud.basic.PositionWidget"
var position_pPositionWidget = 0
var positionString_pPositionWidget = null

func jfields_PositionWidget():
    self.positionString_pPositionWidget = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_PositionWidget_4(position, location, direction, basicColor):
    super.jinit_BasicHud_4(location, direction, 2, basicColor)
    self.jfields_PositionWidget()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.updateMaxHeight = 10
    self.updateMaxWidth = 40
    return self

func get_0():
    return self.position_pPositionWidget

func set_1(position):
    self.position_pPositionWidget = position
    self.positionString_pPositionWidget = PositionWidget.toString_1(get_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paintString_2(graphics, self.positionString_pPositionWidget)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func toString_1(position):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(Integer.toString_1(position))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (position == 1):
        stringBuffer.append_1("st")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif (position == 2):
        stringBuffer.append_1("nd")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif (position == 3):
        stringBuffer.append_1("rd")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        stringBuffer.append_1("th")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

