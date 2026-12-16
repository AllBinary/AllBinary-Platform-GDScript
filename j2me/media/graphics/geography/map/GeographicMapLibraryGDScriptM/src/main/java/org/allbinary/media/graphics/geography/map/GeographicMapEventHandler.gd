# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapEventHandler
extends BasicEventHandler

const jinterfaces_GeographicMapEventHandler = " "
const jclassname_GeographicMapEventHandler = "org.allbinary.media.graphics.geography.map.GeographicMapEventHandler"
var list_pGeographicMapEventHandler = null
static var instance = null
static func jget_instance():
    jclinit_GeographicMapEventHandler()
    return instance
static func jset_instance(value):
    jclinit_GeographicMapEventHandler()
    instance = value
    return value

static var jclinitstate_GeographicMapEventHandler = false
static func jclinit_GeographicMapEventHandler():
    if jclinitstate_GeographicMapEventHandler:
        return
    jclinitstate_GeographicMapEventHandler = true
    instance = GeographicMapEventHandler.new().jinit_GeographicMapEventHandler_0()

func jfields_GeographicMapEventHandler():
    self.list_pGeographicMapEventHandler = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstance_0():
    jclinit_GeographicMapEventHandler()
    return GeographicMapEventHandler.instance

func jinit_GeographicMapEventHandler_0():
    jclinit_GeographicMapEventHandler()
    super.jinit_BasicEventHandler_0()
    self.jfields_GeographicMapEventHandler()
    pass
    return self

func addListener_1(gameLayer):
    if (not self.list_pGeographicMapEventHandler.contains_1(gameLayer)):
        self.list_pGeographicMapEventHandler.add_1(gameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeAllListeners_0():
    self.list_pGeographicMapEventHandler.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.removeAllListeners_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeListener_1(eventListenerInterface):
    self.list_pGeographicMapEventHandler.remove_1(eventListenerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.removeListener_1(eventListenerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fireEvent_0():
    if true:
        var index = self.list_pGeographicMapEventHandler.size_0()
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
                var gameLayer = self.list_pGeographicMapEventHandler.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                gameLayer.move_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, EventStrings.getInstance_0().FIRE_EVENT, e)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

