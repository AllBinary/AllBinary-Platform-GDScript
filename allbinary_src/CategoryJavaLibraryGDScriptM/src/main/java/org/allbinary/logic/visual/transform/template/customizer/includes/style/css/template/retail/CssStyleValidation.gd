# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
class_name CssStyleValidation
extends Validation

const jinterfaces_CssStyleValidation = " DomNodeInterface "
const jclassname_CssStyleValidation = "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation"
var logUtil = null
var cssStyleElementVector = null

func jfields_CssStyleValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CssStyleValidation_0():
    super.jinit_Validation_0()
    self.jfields_CssStyleValidation()
    self.cssStyleElementVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CssStyleValidation_1_Document(document):
    super.jinit_Validation_0()
    self.jfields_CssStyleValidation()
    self.cssStyleElementVector = StylesValidationFactory.getInstance_0().getInstance_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CssStyleValidation_1_HashMap(hashMap):
    super.jinit_Validation_0()
    self.jfields_CssStyleValidation()
    self.cssStyleElementVector = StylesValidationFactory.getInstance_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var isValid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.cssStyleElementVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var i = 0
            while (i < size):
                var styleValidationInterface = self.cssStyleElementVector.get_1(i)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (not J.d_booleanValue_0(styleValidationInterface.isValid_0())):
                    isValid = false
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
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
        var jreturnN68822 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68822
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
    var node = document.createElement_1(StylesData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var styleNode = document.createElement_1(StyleData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(styleNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.cssStyleElementVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var styleDomNodeInterface = self.cssStyleElementVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            styleNode.appendChild_1(styleDomNodeInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

