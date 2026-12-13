# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
class_name CapitalEventHandlerFactory
extends JObject

const jinterfaces_CapitalEventHandlerFactory = " "
const jclassname_CapitalEventHandlerFactory = "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory"
static var capitalEventHandlerArray = null
static func jget_capitalEventHandlerArray():
    jclinit_CapitalEventHandlerFactory()
    return capitalEventHandlerArray
static func jset_capitalEventHandlerArray(value):
    jclinit_CapitalEventHandlerFactory()
    capitalEventHandlerArray = value
    return value

static var jclinitstate_CapitalEventHandlerFactory = false
static func jclinit_CapitalEventHandlerFactory():
    if jclinitstate_CapitalEventHandlerFactory:
        return
    jclinitstate_CapitalEventHandlerFactory = true
    capitalEventHandlerArray = J.jnewarray(10, null)
    jstaticinit0()

func jfields_CapitalEventHandlerFactory():
    return self

func jinit_CapitalEventHandlerFactory_0():
    jclinit_CapitalEventHandlerFactory()
    super.jinit_JObject_0()
    self.jfields_CapitalEventHandlerFactory()
    return self

static func jstaticinit0():
    if true:
        var index = (((int(J.jlen(CapitalEventHandlerFactory.capitalEventHandlerArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = CapitalEventHandler.new().jinit_CapitalEventHandler_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getInstance_1(groupInterface):
    jclinit_CapitalEventHandlerFactory()
    var groupId = J.jd2i(groupInterface.getGroupId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId]

static func removeAll_0():
    jclinit_CapitalEventHandlerFactory()
    if true:
        var index = (((int(J.jlen(CapitalEventHandlerFactory.capitalEventHandlerArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            CapitalEventHandlerFactory.capitalEventHandlerArray[index].removeAllListeners_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

