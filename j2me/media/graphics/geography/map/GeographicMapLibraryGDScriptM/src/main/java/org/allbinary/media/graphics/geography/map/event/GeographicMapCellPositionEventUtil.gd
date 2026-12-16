# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event
class_name GeographicMapCellPositionEventUtil
extends JObject

const jinterfaces_GeographicMapCellPositionEventUtil = " "
const jclassname_GeographicMapCellPositionEventUtil = "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil"
var geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil = null
var geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil = null

func jfields_GeographicMapCellPositionEventUtil():
    self.geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil = GeographicMapCellPositionEventHandler.getInstance_0()
    return self

func jinit_GeographicMapCellPositionEventUtil_1(anyType):
    super.jinit_JObject_0()
    self.jfields_GeographicMapCellPositionEventUtil()
    self.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil = GeographicMapCellPositionEvent.new().jinit_GeographicMapCellPositionEvent_2(anyType, CellPositionFactory.getInstance_0().NONE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func update_1(geographicMapCellPositionTracking):
    self.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil.setGeographicMapCellPosition_1(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil.fireEvent_1(self.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(geographicMapCellPositionTracking):
    self.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil.setGeographicMapCellPosition_1(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil.fireRemoveEvent_1(self.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil)
    if JThrowable.any_pending and JThrowable.pending != null: return

