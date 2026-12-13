# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
class_name AdminEmailInfo
extends BasicEmailInfo

const jinterfaces_AdminEmailInfo = " "
const jclassname_AdminEmailInfo = "org.allbinary.logic.communication.smtp.info.AdminEmailInfo"
var logUtil = null

func jfields_AdminEmailInfo():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AdminEmailInfo_2(subject, textBody):
    super.jinit_BasicEmailInfo_2(subject, textBody)
    self.jfields_AdminEmailInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    var adminConfigurationInterface = AdminConfiguration.new().jinit_AdminConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var contextConfigurationInterface = adminConfigurationInterface.getContextConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var emailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setEmailServerConfigurationInterface_1(emailServerConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

