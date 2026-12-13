# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals
class_name GlobalsValidation
extends Validation

const jinterfaces_GlobalsValidation = " DomNodeInterface "
const jclassname_GlobalsValidation = "org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation"
var logUtil = null
var storeFrontInterface = null

func jfields_GlobalsValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GlobalsValidation_1_String(storeName):
    super.jinit_Validation_0()
    self.jfields_GlobalsValidation()
    self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GlobalsValidation_1_Document(document):
    super.jinit_Validation_0()
    self.jfields_GlobalsValidation()
    JThrowable.jraise(Exception.new().jinit_Exception_1(CommonStrings.getInstance_0().NOT_IMPLEMENTED))
    return self
    return self

func isValid_0():
    while true:
        var valid = true
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68288 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68288
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func toXmlNode_1(document):
    var node = document.createElement_1(GlobalsData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(StoreFrontView.new().jinit_StoreFrontView_1(self.storeFrontInterface).toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

