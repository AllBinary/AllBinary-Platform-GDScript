# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
class_name UserEmailEventConfiguration
extends JObject

const jinterfaces_UserEmailEventConfiguration = " UserEmailEventConfigurationInterface "
const jclassname_UserEmailEventConfiguration = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration"
var logUtil = null
var name = null
var eventListenerClassPath = null

func jfields_UserEmailEventConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UserEmailEventConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_UserEmailEventConfiguration()
    setName_1(StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setEventListenerClassPath_1(StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3("New", self, " Constructor")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserEmailEventConfiguration_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventConfiguration()
    setName_1(hashMap.get_1(UserEmailEventConfigurationData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setEventListenerClassPath_1(hashMap.get_1(UserEmailEventConfigurationData.LISTENER_CLASSPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3((J.jstrs("Log: ") + J.jstr(log_0())), self, " Constructor")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

func getEventListenerClassPath_0():
    return self.eventListenerClassPath

func setEventListenerClassPath_1(eventListenerClassPath):
    self.eventListenerClassPath = eventListenerClassPath

func log_0():
    return (J.jstrs((J.jstrs((J.jstrs((J.jstrs("\nUser Email Event Log Info:") + J.jstrs("\nName: "))) + J.jstrs(getName_0()))) + J.jstrs("\nEventListenerClassPath: "))) + J.jstr(getEventListenerClassPath_0()))

