# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
class_name UserEmailConfiguration
extends JObject

const jinterfaces_UserEmailConfiguration = " UserEmailConfigurationInterface "
const jclassname_UserEmailConfiguration = "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration"
var logUtil = null
var commonStrings = null
var userEmailEventsConfigurationInterface = null

func jfields_UserEmailConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_UserEmailConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_UserEmailConfiguration()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setUserEmailEventsConfigurationInterface_1(UserEmailEventsConfiguration.new().jinit_UserEmailEventsConfiguration_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserEmailConfiguration_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_UserEmailConfiguration()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setUserEmailEventsConfigurationInterface_1(UserEmailEventsConfiguration.new().jinit_UserEmailEventsConfiguration_1(hashMap))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getUserEmailEventsConfigurationInterface_0():
    return self.userEmailEventsConfigurationInterface

func setUserEmailEventsConfigurationInterface_1(userEmailEventsConfigurationInterface):
    self.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface

