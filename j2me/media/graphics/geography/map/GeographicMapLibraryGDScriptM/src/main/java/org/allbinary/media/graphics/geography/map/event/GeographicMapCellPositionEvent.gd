# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event
class_name GeographicMapCellPositionEvent
extends AllBinaryEventObject

const jinterfaces_GeographicMapCellPositionEvent = " "
const jclassname_GeographicMapCellPositionEvent = "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent"
var geographicMapCellPosition_pGeographicMapCellPositionEvent = null

func jfields_GeographicMapCellPositionEvent():
    self.geographicMapCellPosition_pGeographicMapCellPositionEvent = CellPositionFactory.getInstance_0().NONE
    return self

func jinit_GeographicMapCellPositionEvent_2(anyType, geographicMapCellPosition):
    super.jinit_AllBinaryEventObject_1(anyType)
    self.jfields_GeographicMapCellPositionEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geographicMapCellPosition_pGeographicMapCellPositionEvent = geographicMapCellPosition
    return self

func init_1(anyType):
    setSource_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGeographicMapCellPosition_1(geographicMapCellPosition):
    self.geographicMapCellPosition_pGeographicMapCellPositionEvent = geographicMapCellPosition

func getGeographicMapCellPosition_0():
    return self.geographicMapCellPosition_pGeographicMapCellPositionEvent

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("CellPositionEvent: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nGeographicMapCellPosition: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StringUtil.getInstance_0().toString_1(getGeographicMapCellPosition_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

