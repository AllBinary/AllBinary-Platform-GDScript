# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event
class_name MyGraphicItemEventService
extends JObject

const jinterfaces_MyGraphicItemEventService = " "
const jclassname_MyGraphicItemEventService = "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService"
static var listenerList = null
static func jget_listenerList():
    jclinit_MyGraphicItemEventService()
    return listenerList
static func jset_listenerList(value):
    jclinit_MyGraphicItemEventService()
    listenerList = value
    return value
static var DELETE = "delete"
static func jget_DELETE():
    jclinit_MyGraphicItemEventService()
    return DELETE
static func jset_DELETE(value):
    jclinit_MyGraphicItemEventService()
    DELETE = value
    return value
static var DESELECT = "deselect"
static func jget_DESELECT():
    jclinit_MyGraphicItemEventService()
    return DESELECT
static func jset_DESELECT(value):
    jclinit_MyGraphicItemEventService()
    DESELECT = value
    return value
static var SELECT = "select"
static func jget_SELECT():
    jclinit_MyGraphicItemEventService()
    return SELECT
static func jset_SELECT(value):
    jclinit_MyGraphicItemEventService()
    SELECT = value
    return value
static var DUPLICATE = "duplicate"
static func jget_DUPLICATE():
    jclinit_MyGraphicItemEventService()
    return DUPLICATE
static func jset_DUPLICATE(value):
    jclinit_MyGraphicItemEventService()
    DUPLICATE = value
    return value
static var ROTATE = "rotate"
static func jget_ROTATE():
    jclinit_MyGraphicItemEventService()
    return ROTATE
static func jset_ROTATE(value):
    jclinit_MyGraphicItemEventService()
    ROTATE = value
    return value

static var jclinitstate_MyGraphicItemEventService = false
static func jclinit_MyGraphicItemEventService():
    if jclinitstate_MyGraphicItemEventService:
        return
    jclinitstate_MyGraphicItemEventService = true
    listenerList = EventListenerList.new().jinit_EventListenerList_0()

func jfields_MyGraphicItemEventService():
    return self

func jinit_MyGraphicItemEventService_0():
    jclinit_MyGraphicItemEventService()
    super.jinit_JObject_0()
    self.jfields_MyGraphicItemEventService()
    pass
    return self

static func addListener_1(listener):
    jclinit_MyGraphicItemEventService()
    MyGraphicItemEventService.listenerList.add_2((J.d_getClass_0(listener)), listener)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func removeListener_1(listener):
    jclinit_MyGraphicItemEventService()
    MyGraphicItemEventService.listenerList.remove_2((J.d_getClass_0(listener)), listener)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func fire_1(evt):
    jclinit_MyGraphicItemEventService()
    var listeners = MyGraphicItemEventService.listenerList.getListenerList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var i = 0
        while (i < J.jlen(listeners)):
            if J.jsame(listeners[i], J.d_getClass_0(listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])):
                if (J.d_compareTo_1(evt.getCommand_0(), MyGraphicItemEventService.SELECT) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).highlight_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyGraphicItemEventService.DESELECT) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).deselect_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyGraphicItemEventService.DELETE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).delete_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyGraphicItemEventService.DUPLICATE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).duplicate_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (J.d_compareTo_1(evt.getCommand_0(), MyGraphicItemEventService.ROTATE) == 0):
                    (listeners[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).rotate_1(evt)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return

