# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event
class_name GeographicMapCellPositionEventHandler
extends BasicEventHandler

const jinterfaces_GeographicMapCellPositionEventHandler = " "
const jclassname_GeographicMapCellPositionEventHandler = "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler"
var list_pGeographicMapCellPositionEventHandler = null
static var instance = null
static func jget_instance():
    jclinit_GeographicMapCellPositionEventHandler()
    return instance
static func jset_instance(value):
    jclinit_GeographicMapCellPositionEventHandler()
    instance = value
    return value

static var jclinitstate_GeographicMapCellPositionEventHandler = false
static func jclinit_GeographicMapCellPositionEventHandler():
    if jclinitstate_GeographicMapCellPositionEventHandler:
        return
    jclinitstate_GeographicMapCellPositionEventHandler = true
    instance = GeographicMapCellPositionEventHandler.new().jinit_GeographicMapCellPositionEventHandler_0()

func jfields_GeographicMapCellPositionEventHandler():
    self.list_pGeographicMapCellPositionEventHandler = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstance_0():
    jclinit_GeographicMapCellPositionEventHandler()
    return GeographicMapCellPositionEventHandler.instance

func jinit_GeographicMapCellPositionEventHandler_0():
    jclinit_GeographicMapCellPositionEventHandler()
    super.jinit_BasicEventHandler_0()
    self.jfields_GeographicMapCellPositionEventHandler()
    pass
    return self

func addListener_1(miniMapLayer):
    if (not self.list_pGeographicMapCellPositionEventHandler.contains_1(miniMapLayer)):
        self.list_pGeographicMapCellPositionEventHandler.add_1(miniMapLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeAllListeners_0():
    self.list_pGeographicMapCellPositionEventHandler.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.removeAllListeners_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeListener_1(eventListenerInterface):
    self.list_pGeographicMapCellPositionEventHandler.remove_1(eventListenerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.removeListener_1(eventListenerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fireEvent_1(eventObject):
    if true:
        var index = self.list_pGeographicMapCellPositionEventHandler.size_0()
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= 0)): break
            while true:
                var miniMapLayer = self.list_pGeographicMapCellPositionEventHandler.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                miniMapLayer.onGeographicMapCellPositionEvent_1(eventObject)
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, EventStrings.getInstance_0().FIRE_EVENT, e)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.fireEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fireRemoveEvent_1(eventObject):
    var list = self.eventListenerInterfaceList
    if true:
        var index = self.list_pGeographicMapCellPositionEventHandler.size_0()
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp4 = index
            if not ((jtemp4 >= 0)): break
            while true:
                var miniMapLayer = self.list_pGeographicMapCellPositionEventHandler.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                miniMapLayer.onRemoveGeographicMapCellPositionEvent_1(eventObject)
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, EventStrings.getInstance_0().FIRE_EVENT, e)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var eventListenerInterface = null
    var geographicMapCellPositionEventListenerInterface = null
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            while true:
                eventListenerInterface = list.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                geographicMapCellPositionEventListenerInterface = (eventListenerInterface)
                geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent_1(eventObject)
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, EventStrings.getInstance_0().FIRE_EVENT, e)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_2(eventObject, eventListenerInterface):
    var geographicMapCellPositionEventListenerInterface = (eventListenerInterface)
    geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

