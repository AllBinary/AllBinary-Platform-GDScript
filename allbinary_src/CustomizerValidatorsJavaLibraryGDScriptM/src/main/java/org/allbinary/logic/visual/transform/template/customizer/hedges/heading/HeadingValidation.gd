# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
class_name HeadingValidation
extends Validation

const jinterfaces_HeadingValidation = " DomNodeInterface "
const jclassname_HeadingValidation = "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation"
var logUtil = null
var title = null
var logo = null

func jfields_HeadingValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_HeadingValidation_0():
    super.jinit_Validation_0()
    self.jfields_HeadingValidation()
    self.title = TitleValidation.new().jinit_TitleValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logo = LogoValidation.new().jinit_LogoValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_HeadingValidation_1_Document(document):
    super.jinit_Validation_0()
    self.jfields_HeadingValidation()
    var headingNodeList = document.getElementsByTagName_1(HeadingData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var titleNode = DomSearchHelper.getNode_2(TitleData.getInstance_0().NAME, headingNodeList.item_1(0).getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var logoNode = DomSearchHelper.getNode_2(LogoData.getInstance_0().NAME, headingNodeList.item_1(0).getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.title = TitleValidation.new().jinit_TitleValidation_1(titleNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logo = LogoValidation.new().jinit_LogoValidation_1(logoNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_HeadingValidation_1_HashMap(hashMap):
    super.jinit_Validation_0()
    self.jfields_HeadingValidation()
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(hashMap):
    self.title = TitleValidation.new().jinit_TitleValidation_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logo = LogoValidation.new().jinit_LogoValidation_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    while true:
        var valid = true
        var titleValid = true
        var logoValid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(self.title.isValid_0())):
            titleValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(self.logo.isValid_0())):
            logoValid = false
        else:
            self.logo.processLogoFile_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((not J.d_booleanValue_0(titleValid)) and (not J.d_booleanValue_0(logoValid))):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("HeadingValidation: ") + J.jstr(valid)), self, self.commonStrings.IS_VALID)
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
        var valid = true
        var titleValid = true
        var logoValid = true
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(self.title.isValid_0())):
            titleValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(self.logo.isValid_0())):
            logoValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((not J.d_booleanValue_0(titleValid)) and (not J.d_booleanValue_0(logoValid))):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(valid)):
            stringBuffer.append_1("Include a title and/or logo for the header.")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69749 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69749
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
    var node = document.createElement_1(HeadingData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(self.logo.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(self.title.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

