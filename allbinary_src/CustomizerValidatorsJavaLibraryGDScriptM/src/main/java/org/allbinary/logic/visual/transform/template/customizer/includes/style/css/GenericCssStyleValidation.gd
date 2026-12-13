# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
class_name GenericCssStyleValidation
extends Validation

const jinterfaces_GenericCssStyleValidation = " DomNodeInterface "
const jclassname_GenericCssStyleValidation = "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.GenericCssStyleValidation"
var logUtil = null

func jfields_GenericCssStyleValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericCssStyleValidation_0():
    super.jinit_Validation_0()
    self.jfields_GenericCssStyleValidation()
    pass
    return self

func jinit_GenericCssStyleValidation_1_Document(document):
    super.jinit_Validation_0()
    self.jfields_GenericCssStyleValidation()
    var nodeList = document.getElementsByTagName_1(StylesData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GenericCssStyleValidation_1_HashMap(hashMap):
    super.jinit_Validation_0()
    self.jfields_GenericCssStyleValidation()
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(hashMap):
    pass

func isValid_0():
    while true:
        var isValid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("End: ") + J.jstr(isValid)), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return isValid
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
        var jreturnN68378 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68378
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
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
    var node = ModDomHelper.createNameValueNodes_3(document, BodyData.getInstance_0().NAME, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

