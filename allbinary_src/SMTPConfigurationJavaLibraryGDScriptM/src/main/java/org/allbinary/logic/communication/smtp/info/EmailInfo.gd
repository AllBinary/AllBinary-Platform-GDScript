# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
class_name EmailInfo
extends JObject

const jinterfaces_EmailInfo = " "
const jclassname_EmailInfo = "org.allbinary.logic.communication.smtp.info.EmailInfo"
var logUtil = null
var basicEmailInfo = null
var htmlAttachment = null
var contentBase = null

func jfields_EmailInfo():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_EmailInfo_1(basicEmailInfo):
    super.jinit_JObject_0()
    self.jfields_EmailInfo()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_3(basicEmailInfo, null, null)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_EmailInfo_3(basicEmailInfo, htmlAttachment, contentBase):
    super.jinit_JObject_0()
    self.jfields_EmailInfo()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_3(basicEmailInfo, null, null)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_3(basicEmailInfo, htmlAttachment, contentBase):
    self.basicEmailInfo = basicEmailInfo
    self.htmlAttachment = htmlAttachment
    self.contentBase = contentBase

func getBasicEmailInfo_0():
    return self.basicEmailInfo

func getHtmlAttachment_0():
    return self.htmlAttachment

func getContentBase_0():
    return self.contentBase

func toString_0():
    return (J.jstrs("Email Info: \n ") + J.jstrs(J.d_toString_0(getBasicEmailInfo_0())))

