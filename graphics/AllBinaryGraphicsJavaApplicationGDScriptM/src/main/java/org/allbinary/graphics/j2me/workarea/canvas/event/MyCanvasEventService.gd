# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas.event
class_name MyCanvasEventService
extends JObject

const jinterfaces_MyCanvasEventService = " "
const jclassname_MyCanvasEventService = "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService"
static var listenerList = null
static func jget_listenerList():
    jclinit_MyCanvasEventService()
    return listenerList
static func jset_listenerList(value):
    jclinit_MyCanvasEventService()
    listenerList = value
    return value
static var DELETE = "delete"
static func jget_DELETE():
    jclinit_MyCanvasEventService()
    return DELETE
static func jset_DELETE(value):
    jclinit_MyCanvasEventService()
    DELETE = value
    return value
static var DUPLICATE = "duplicate"
static func jget_DUPLICATE():
    jclinit_MyCanvasEventService()
    return DUPLICATE
static func jset_DUPLICATE(value):
    jclinit_MyCanvasEventService()
    DUPLICATE = value
    return value
static var SELECT = "select"
static func jget_SELECT():
    jclinit_MyCanvasEventService()
    return SELECT
static func jset_SELECT(value):
    jclinit_MyCanvasEventService()
    SELECT = value
    return value
static var ROTATE = "rotate"
static func jget_ROTATE():
    jclinit_MyCanvasEventService()
    return ROTATE
static func jset_ROTATE(value):
    jclinit_MyCanvasEventService()
    ROTATE = value
    return value
static var EXPLODE = "explode"
static func jget_EXPLODE():
    jclinit_MyCanvasEventService()
    return EXPLODE
static func jset_EXPLODE(value):
    jclinit_MyCanvasEventService()
    EXPLODE = value
    return value
static var AUTOEXPLODE = "autoExplode"
static func jget_AUTOEXPLODE():
    jclinit_MyCanvasEventService()
    return AUTOEXPLODE
static func jset_AUTOEXPLODE(value):
    jclinit_MyCanvasEventService()
    AUTOEXPLODE = value
    return value
static var CENTER = "center"
static func jget_CENTER():
    jclinit_MyCanvasEventService()
    return CENTER
static func jset_CENTER(value):
    jclinit_MyCanvasEventService()
    CENTER = value
    return value

static var jclinitstate_MyCanvasEventService = false
static func jclinit_MyCanvasEventService():
    if jclinitstate_MyCanvasEventService:
        return
    jclinitstate_MyCanvasEventService = true
    listenerList = EventListenerList.new().jinit_EventListenerList_0()

func jfields_MyCanvasEventService():
    return self

func jinit_MyCanvasEventService_0():
    jclinit_MyCanvasEventService()
    super.jinit_JObject_0()
    self.jfields_MyCanvasEventService()
    pass
    return self

static func addListener_1(listener):
    jclinit_MyCanvasEventService()
    MyCanvasEventService.listenerList.add_2((J.d_getClass_0(listener)), listener)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func removeListener_1(listener):
    jclinit_MyCanvasEventService()
    MyCanvasEventService.listenerList.remove_2((J.d_getClass_0(listener)), listener)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func fire_1(evt):
    jclinit_MyCanvasEventService()
    var listeners = MyCanvasEventService.listenerList.getListenerList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var i = 0
        while (i < J.jlen(listeners)):
            if J.jsame(listeners[i], J.d_getClass_0(listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])):
                if (J.d_compareTo_1(evt.getCommand_0(), MyCanvasEventService.DELETE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).delete_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyCanvasEventService.DUPLICATE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).duplicate_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyCanvasEventService.SELECT) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).select_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyCanvasEventService.ROTATE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).rotate_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyCanvasEventService.EXPLODE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).explode_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyCanvasEventService.AUTOEXPLODE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).autoExplode_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyCanvasEventService.CENTER) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).center_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return

