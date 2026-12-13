# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
class_name UserEmailEventsConfiguration
extends JObject

const jinterfaces_UserEmailEventsConfiguration = " UserEmailEventsConfigurationInterface "
const jclassname_UserEmailEventsConfiguration = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration"
var logUtil = null
var commonStrings = null
var emailEventHashMap = null

func jfields_UserEmailEventsConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_UserEmailEventsConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_UserEmailEventsConfiguration()
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserEmailEventsConfiguration_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventsConfiguration()
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.emailEventHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, " Constructor")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getEventConfigurationHashMap_0():
    return self.emailEventHashMap

func addUserEmailEventConfiguration_1(userEmailEventConfigurationInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3((J.jstrs("Adding: ") + J.jstr(userEmailEventConfigurationInterface.log_0())), self, "addUserEmailEventConfiguration")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.emailEventHashMap.put_2(userEmailEventConfigurationInterface.getName_0(), userEmailEventConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getEventListener_3(abeClientInformation, userEmailEventNameData, userInterface):
    var userEmailEventConfigurationInterface = self.emailEventHashMap.get_1(J.d_toString_0(userEmailEventNameData))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return UserEmailEventListenerFactory.getInstance_3(abeClientInformation, userEmailEventConfigurationInterface, userInterface)

