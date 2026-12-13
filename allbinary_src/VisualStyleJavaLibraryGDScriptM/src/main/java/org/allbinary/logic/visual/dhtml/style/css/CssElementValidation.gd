# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
class_name CssElementValidation
extends CssElementView

const jinterfaces_CssElementValidation = " ValidationInterface "
const jclassname_CssElementValidation = "org.allbinary.logic.visual.dhtml.style.css.CssElementValidation"
var logUtil = null

func jfields_CssElementValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CssElementValidation_0():
    super.jinit_CssElementView_0()
    self.jfields_CssElementValidation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CssElementValidation_1(node):
    super.jinit_CssElementView_1(node)
    self.jfields_CssElementValidation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var valid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("CssElementValidation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("CssElementValidation: ") + J.jstr(valid)), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate data", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(getValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(" Css Style is not valid.")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67993 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67993
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation info error", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Data"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

