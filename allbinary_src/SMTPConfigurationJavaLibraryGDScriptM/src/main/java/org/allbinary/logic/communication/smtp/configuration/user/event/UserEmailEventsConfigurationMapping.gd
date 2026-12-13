# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
class_name UserEmailEventsConfigurationMapping
extends JObject

const jinterfaces_UserEmailEventsConfigurationMapping = " TableMappingInterface "
const jclassname_UserEmailEventsConfigurationMapping = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping"
var userEmailEventsConfigurationInterface = null

func jfields_UserEmailEventsConfigurationMapping():
    return self

func jinit_UserEmailEventsConfigurationMapping_1(userEmailEventsConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventsConfigurationMapping()
    self.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getKey_0():
    return UserEmailEventsConfigurationData.NAME

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

