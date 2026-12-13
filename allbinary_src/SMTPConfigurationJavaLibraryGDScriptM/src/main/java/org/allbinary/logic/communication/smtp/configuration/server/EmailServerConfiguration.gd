# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
class_name EmailServerConfiguration
extends JObject

const jinterfaces_EmailServerConfiguration = " EmailServerConfigurationInterface "
const jclassname_EmailServerConfiguration = "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration"
var logUtil = null
var accountName = null
var password = null
var smtpServer = null

func jfields_EmailServerConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_EmailServerConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_EmailServerConfiguration()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSmtpServer_1(StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_EmailServerConfiguration_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_EmailServerConfiguration()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, "EmailServerConfiguration(HashMap)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAccountName_1(hashMap.get_1(EmailServerConfigurationData.ACCOUNT))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setPassword_1(hashMap.get_1(EmailServerConfigurationData.PASSWORD))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSmtpServer_1(hashMap.get_1(EmailServerConfigurationData.SERVER))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_EmailServerConfiguration_3(account, password, server):
    super.jinit_JObject_0()
    self.jfields_EmailServerConfiguration()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, "EmailServerConfiguration(HashMap)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAccountName_1(account)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setPassword_1(password)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSmtpServer_1(server)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setSmtpServer_1(value):
    self.smtpServer = value

func getSmtpServer_0():
    return self.smtpServer

func getAccountName_0():
    return self.accountName

func setAccountName_1(accountName):
    self.accountName = accountName

func getPassword_0():
    return self.password

func setPassword_1(password):
    self.password = password

func log_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3(toString_0(), self, "EmailServerConfiguration")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    return (J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Email Server Configuration:\n") + J.jstrs("Smtp Server: \n"))) + J.jstr(getSmtpServer_0()))) + J.jstrs("\nAccount Name: "))) + J.jstr(getAccountName_0()))) + J.jstrs("\nPassword: "))) + J.jstr(getPassword_0()))

