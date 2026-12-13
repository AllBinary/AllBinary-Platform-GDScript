# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
class_name UserConfiguration
extends JObject

const jinterfaces_UserConfiguration = " UserConfigurationInterface "
const jclassname_UserConfiguration = "org.allbinary.business.user.modules.configuration.UserConfiguration"
var userEmailConfigurationInterface = null
var timeCreated = null
var timeLastModified = null

func jfields_UserConfiguration():
    return self

func jinit_UserConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_UserConfiguration()
    self.userEmailConfigurationInterface = UserEmailConfiguration.new().jinit_UserEmailConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeCreated = TimeCreated.new().jinit_TimeCreated_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeLastModified = TimeLastModified.new().jinit_TimeLastModified_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_UserConfiguration_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_UserConfiguration()
    self.userEmailConfigurationInterface = UserEmailConfiguration.new().jinit_UserEmailConfiguration_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeCreated = TimeCreated.new().jinit_TimeCreated_1(hashMap.get_1(EntryData.getInstance_0().TIMECREATED))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeLastModified = TimeLastModified.new().jinit_TimeLastModified_1(hashMap.get_1(EntryData.getInstance_0().LASTMODIFIED))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getUserEmailConfigurationInterface_0():
    return self.userEmailConfigurationInterface

func setUserEmailConfigurationInterface_1(userEmailConfigurationInterface):
    self.userEmailConfigurationInterface = userEmailConfigurationInterface

func getTimeCreated_0():
    return self.timeCreated

func getTimeLastModified_0():
    return self.timeLastModified

func setTimeCreated_1(timeCreated):
    self.timeCreated = timeCreated

func setTimeLastModified_1(timeLastModified):
    self.timeLastModified = timeLastModified

