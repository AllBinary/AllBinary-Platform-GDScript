# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
class_name EmailServerConfigurationMapping
extends JObject

const jinterfaces_EmailServerConfigurationMapping = " TableMappingInterface "
const jclassname_EmailServerConfigurationMapping = "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping"
var emailServerConfigurationInterface = null

func jfields_EmailServerConfigurationMapping():
    return self

func jinit_EmailServerConfigurationMapping_1(emailServerConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_EmailServerConfigurationMapping()
    self.emailServerConfigurationInterface = emailServerConfigurationInterface
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EmailServerConfigurationData.SERVER, self.emailServerConfigurationInterface.getSmtpServer_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EmailServerConfigurationData.ACCOUNT, self.emailServerConfigurationInterface.getAccountName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EmailServerConfigurationData.PASSWORD, self.emailServerConfigurationInterface.getPassword_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getKey_0():
    return EmailServerConfigurationData.NAME

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.emailServerConfigurationInterface.getSmtpServer_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

