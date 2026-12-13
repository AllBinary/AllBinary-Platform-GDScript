# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.page
class_name PageValidation
extends Validation

const jinterfaces_PageValidation = " DomNodeInterface "
const jclassname_PageValidation = "org.allbinary.logic.visual.transform.template.customizer.page.PageValidation"
var logUtil = null
var title = null

func jfields_PageValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PageValidation_0():
    super.jinit_Validation_0()
    self.jfields_PageValidation()
    self.title = TitleValidation.new().jinit_TitleValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_PageValidation_1_Document(document):
    super.jinit_Validation_0()
    self.jfields_PageValidation()
    var node = DomSearchHelper.getNode_2(TitleData.getInstance_0().NAME, document.getElementsByTagName_1(PageData.getInstance_0().NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.title = TitleValidation.new().jinit_TitleValidation_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_PageValidation_1_HashMap(hashMap):
    super.jinit_Validation_0()
    self.jfields_PageValidation()
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(hashMap):
    self.title = TitleValidation.new().jinit_TitleValidation_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    while true:
        var valid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("PageValidation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(self.title.isValid_0())):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("PageValidation: ") + J.jstr(valid)), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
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
        if (not J.d_booleanValue_0(self.title.isValid_0())):
            stringBuffer.append_1(self.title.validationInfo_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68674 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68674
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
    var node = document.createElement_1(PageData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(self.title.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

