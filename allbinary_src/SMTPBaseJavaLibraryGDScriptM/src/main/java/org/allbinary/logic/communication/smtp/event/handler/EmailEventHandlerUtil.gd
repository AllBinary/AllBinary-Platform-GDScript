# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler
class_name EmailEventHandlerUtil
extends JObject

const jinterfaces_EmailEventHandlerUtil = " "
const jclassname_EmailEventHandlerUtil = "org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_EmailEventHandlerUtil()
    return instance
static func jset_instance(value):
    jclinit_EmailEventHandlerUtil()
    instance = value
    return value

static var jclinitstate_EmailEventHandlerUtil = false
static func jclinit_EmailEventHandlerUtil():
    if jclinitstate_EmailEventHandlerUtil:
        return
    jclinitstate_EmailEventHandlerUtil = true
    instance = EmailEventHandlerUtil.new().jinit_EmailEventHandlerUtil_0()

func jfields_EmailEventHandlerUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_EmailEventHandlerUtil()
    return EmailEventHandlerUtil.instance

func jinit_EmailEventHandlerUtil_0():
    jclinit_EmailEventHandlerUtil()
    super.jinit_JObject_0()
    self.jfields_EmailEventHandlerUtil()
    pass
    return self

func getEventHandler_3(abeClientInformation, userEmailEventNameData, userVector):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("Returning UserEmailEventHandler for ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(userVector.size_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" users.")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "getEventHandler")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailEventHandler = UserEmailEventHandler.new().jinit_UserEmailEventHandler_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    userEmailEventHandler.addListener_1(LogUserEmailEventListenerModule.new().jinit_LogUserEmailEventListenerModule_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = userVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var userInterface = userVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var vector = EmailEventHandlerUtil.getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            userEmailEventHandler.addListener_1(vector)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return userEmailEventHandler

static func getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface):
    jclinit_EmailEventHandlerUtil()
    var userConfigurationInterface = userInterface.getUserConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailConfigurationInterface = userConfigurationInterface.getUserEmailConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailEventListenerInterface = userEmailEventsConfigurationInterface.getEventListener_3(abeClientInformation, userEmailEventNameData, userInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(userEmailEventListenerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

