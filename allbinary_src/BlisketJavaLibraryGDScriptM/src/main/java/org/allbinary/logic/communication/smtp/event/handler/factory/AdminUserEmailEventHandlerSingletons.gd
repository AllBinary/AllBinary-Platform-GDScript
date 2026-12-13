# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory
class_name AdminUserEmailEventHandlerSingletons
extends JObject

const jinterfaces_AdminUserEmailEventHandlerSingletons = " "
const jclassname_AdminUserEmailEventHandlerSingletons = "org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons"
var logUtil = null
var commonStrings = null
var userEmailEventHandlerHashMap = null
static var instance = null
static func jget_instance():
    jclinit_AdminUserEmailEventHandlerSingletons()
    return instance
static func jset_instance(value):
    jclinit_AdminUserEmailEventHandlerSingletons()
    instance = value
    return value

static var jclinitstate_AdminUserEmailEventHandlerSingletons = false
static func jclinit_AdminUserEmailEventHandlerSingletons():
    if jclinitstate_AdminUserEmailEventHandlerSingletons:
        return
    jclinitstate_AdminUserEmailEventHandlerSingletons = true
    instance = AdminUserEmailEventHandlerSingletons.new().jinit_AdminUserEmailEventHandlerSingletons_0()

func jfields_AdminUserEmailEventHandlerSingletons():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.userEmailEventHandlerHashMap = StdUtil.getInstance_0().createHashMap_0()
    return self

static func getInstance_0():
    jclinit_AdminUserEmailEventHandlerSingletons()
    return AdminUserEmailEventHandlerSingletons.instance

func jinit_AdminUserEmailEventHandlerSingletons_0():
    jclinit_AdminUserEmailEventHandlerSingletons()
    super.jinit_JObject_0()
    self.jfields_AdminUserEmailEventHandlerSingletons()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_2(abeClientInformation, userEmailEventNameData):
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
        var userVector = UserEntityFactory.getInstance_0().getAdministrators_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var newUserEmailEventHandler = EmailEventHandlerUtil.getInstance_0().getEventHandler_3(abeClientInformation, userEmailEventNameData, userVector)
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

