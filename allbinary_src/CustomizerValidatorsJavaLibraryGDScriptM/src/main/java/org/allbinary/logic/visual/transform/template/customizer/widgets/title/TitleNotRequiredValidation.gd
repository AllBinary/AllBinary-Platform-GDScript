# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title
class_name TitleNotRequiredValidation
extends TitleView

const jinterfaces_TitleNotRequiredValidation = " ValidationInterface "
const jclassname_TitleNotRequiredValidation = "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation"
var logUtil = null

func jfields_TitleNotRequiredValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TitleNotRequiredValidation_0():
    super.jinit_TitleView_0()
    self.jfields_TitleNotRequiredValidation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TitleNotRequiredValidation_1_Node(node):
    super.jinit_TitleView_1(node)
    self.jfields_TitleNotRequiredValidation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TitleNotRequiredValidation_1_HashMap(hashMap):
    super.jinit_TitleView_1(hashMap)
    self.jfields_TitleNotRequiredValidation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var valid = true
        if (not StringValidationUtil.getInstance_0().isValidNotRequired_3(getTitle_0(), 0, TitleData.getInstance_0().MAXLEN)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Title: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(getTitle_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("End: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendboolean_1(valid)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Title is not valid.")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68551 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68551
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

