# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler.factory
class_name StoreAdminUserEmailEventHandlerSingletons
extends JObject

const jinterfaces_StoreAdminUserEmailEventHandlerSingletons = " "
const jclassname_StoreAdminUserEmailEventHandlerSingletons = "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons"
var logUtil = null
var commonStrings = null
var userEmailEventHandlerHashMap = null
static var instance = null
static func jget_instance():
    jclinit_StoreAdminUserEmailEventHandlerSingletons()
    return instance
static func jset_instance(value):
    jclinit_StoreAdminUserEmailEventHandlerSingletons()
    instance = value
    return value

static var jclinitstate_StoreAdminUserEmailEventHandlerSingletons = false
static func jclinit_StoreAdminUserEmailEventHandlerSingletons():
    if jclinitstate_StoreAdminUserEmailEventHandlerSingletons:
        return
    jclinitstate_StoreAdminUserEmailEventHandlerSingletons = true
    instance = StoreAdminUserEmailEventHandlerSingletons.new().jinit_StoreAdminUserEmailEventHandlerSingletons_0()

func jfields_StoreAdminUserEmailEventHandlerSingletons():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.userEmailEventHandlerHashMap = StdUtil.getInstance_0().createHashMap_0()
    return self

static func getInstance_0():
    jclinit_StoreAdminUserEmailEventHandlerSingletons()
    return StoreAdminUserEmailEventHandlerSingletons.instance

func jinit_StoreAdminUserEmailEventHandlerSingletons_0():
    jclinit_StoreAdminUserEmailEventHandlerSingletons()
    super.jinit_JObject_0()
    self.jfields_StoreAdminUserEmailEventHandlerSingletons()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_3(userEmailEventNameData, abeClientInformation, storeFrontInterface):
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
        var userVector = UserEntityFactory.getInstance_0().getStoreManagers_1(storeFrontInterface)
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

