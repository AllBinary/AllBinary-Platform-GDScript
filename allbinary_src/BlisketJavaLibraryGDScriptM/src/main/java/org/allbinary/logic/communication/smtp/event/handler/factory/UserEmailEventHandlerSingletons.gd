# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory
class_name UserEmailEventHandlerSingletons
extends JObject

const jinterfaces_UserEmailEventHandlerSingletons = " "
const jclassname_UserEmailEventHandlerSingletons = "org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons"
var logUtil = null
var commonStrings = null
var userEmailEventHandlerHashMap = null
static var instance = null
static func jget_instance():
    jclinit_UserEmailEventHandlerSingletons()
    return instance
static func jset_instance(value):
    jclinit_UserEmailEventHandlerSingletons()
    instance = value
    return value

static var jclinitstate_UserEmailEventHandlerSingletons = false
static func jclinit_UserEmailEventHandlerSingletons():
    if jclinitstate_UserEmailEventHandlerSingletons:
        return
    jclinitstate_UserEmailEventHandlerSingletons = true
    instance = UserEmailEventHandlerSingletons.new().jinit_UserEmailEventHandlerSingletons_0()

func jfields_UserEmailEventHandlerSingletons():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.userEmailEventHandlerHashMap = StdUtil.getInstance_0().createHashMap_0()
    return self

static func getInstance_0():
    jclinit_UserEmailEventHandlerSingletons()
    return UserEmailEventHandlerSingletons.instance

func jinit_UserEmailEventHandlerSingletons_0():
    jclinit_UserEmailEventHandlerSingletons()
    super.jinit_JObject_0()
    self.jfields_UserEmailEventHandlerSingletons()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_3(abeClientInformation, userEmailEventNameData, userInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userEmailEventHandler = self.userEmailEventHandlerHashMap.get_1(userEmailEventNameData)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (userEmailEventHandler == null):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3("Creating New Named UserEmailEventHandler", self, self.commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var newUserEmailEventHandler = UserEmailEventHandler.new().jinit_UserEmailEventHandler_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var vector = EmailEventHandlerUtil.getUserEmailEventListenerVector_3(abeClientInformation, userEmailEventNameData, userInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        newUserEmailEventHandler.addListener_1(vector)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        newUserEmailEventHandler.addListener_1(LogUserEmailEventListenerModule.new().jinit_LogUserEmailEventListenerModule_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.userEmailEventHandlerHashMap.put_2(userEmailEventNameData, newUserEmailEventHandler)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return newUserEmailEventHandler
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3("Returning existing UserEmailEventHandler", self, self.commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return userEmailEventHandler
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

