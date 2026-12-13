# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event
class_name UserEmailEventConfigurationMapping
extends JObject

const jinterfaces_UserEmailEventConfigurationMapping = " TableMappingInterface "
const jclassname_UserEmailEventConfigurationMapping = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping"
var userEmailEventConfigurationInterface = null

func jfields_UserEmailEventConfigurationMapping():
    return self

func jinit_UserEmailEventConfigurationMapping_1(userEmailEventConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventConfigurationMapping()
    self.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(UserEmailEventConfigurationData.NAME, self.userEmailEventConfigurationInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(UserEmailEventConfigurationData.LISTENER_CLASSPATH, self.userEmailEventConfigurationInterface.getEventListenerClassPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getKey_0():
    return UserEmailEventConfigurationData.NAME

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.userEmailEventConfigurationInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.userEmailEventConfigurationInterface.getEventListenerClassPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

