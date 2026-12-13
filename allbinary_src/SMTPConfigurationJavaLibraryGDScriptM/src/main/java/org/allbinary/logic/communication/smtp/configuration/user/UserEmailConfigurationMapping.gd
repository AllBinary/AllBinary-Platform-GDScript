# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user
class_name UserEmailConfigurationMapping
extends JObject

const jinterfaces_UserEmailConfigurationMapping = " TableMappingInterface "
const jclassname_UserEmailConfigurationMapping = "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping"
var userEmailConfigurationInterface = null

func jfields_UserEmailConfigurationMapping():
    return self

func jinit_UserEmailConfigurationMapping_1(userEmailConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserEmailConfigurationMapping()
    self.userEmailConfigurationInterface = userEmailConfigurationInterface
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getKey_0():
    return UserEmailConfigurationData.NAME

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

