# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
class_name StoreEmailInfo
extends BasicEmailInfo

const jinterfaces_StoreEmailInfo = " "
const jclassname_StoreEmailInfo = "org.allbinary.logic.communication.smtp.info.StoreEmailInfo"
var logUtil = null
var storeFrontInterface = null

func jfields_StoreEmailInfo():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreEmailInfo_3(storeFrontInterface, subject, textBody):
    super.jinit_BasicEmailInfo_2(subject, textBody)
    self.jfields_StoreEmailInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontInterface = storeFrontInterface
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    var contextConfigurationInterface = self.storeFrontInterface.getContextConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var emailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setEmailServerConfigurationInterface_1(emailServerConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

