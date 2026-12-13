# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
class_name ContextConfiguration
extends JObject

const jinterfaces_ContextConfiguration = " ContextConfigurationInterface "
const jclassname_ContextConfiguration = "org.allbinary.business.context.configuration.ContextConfiguration"
var logUtil = null
var commonStrings = null
var emailServerConfigurationInterface = null

func jfields_ContextConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ContextConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_ContextConfiguration()
    self.logUtil.putF_3(self.commonStrings.START, self, "ContextConfiguration")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setEmailServerConfigurationInterface_1(EmailServerConfiguration.new().jinit_EmailServerConfiguration_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ContextConfiguration_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_ContextConfiguration()
    self.logUtil.putF_3(self.commonStrings.START, self, "ContextConfiguration(HashMap)")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setEmailServerConfigurationInterface_1(EmailServerConfiguration.new().jinit_EmailServerConfiguration_1(hashMap))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getEmailServerConfigurationInterface_0():
    return self.emailServerConfigurationInterface

func setEmailServerConfigurationInterface_1(emailServerConfigurationInterface):
    self.emailServerConfigurationInterface = emailServerConfigurationInterface

