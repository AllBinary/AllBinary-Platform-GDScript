# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta
class_name MetaValidation
extends Validation

const jinterfaces_MetaValidation = " DomNodeInterface "
const jclassname_MetaValidation = "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation"
var logUtil = null
var label = null
var name = null
var httpEquiv = null
var content = null

func jfields_MetaValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MetaValidation_4(htmlMetaAttributeData, label, attributeValue, contentValue):
    super.jinit_Validation_0()
    self.jfields_MetaValidation()
    self.label = label
    if htmlMetaAttributeData.equals_1(HtmlMetaAttributeDataFactory.getInstance_0().HTTP_EQUIV):
        self.httpEquiv = attributeValue
    elif htmlMetaAttributeData.equals_1(HtmlMetaAttributeDataFactory.getInstance_0().NAME):
        self.name = attributeValue
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.content = contentValue
    return self

func jinit_MetaValidation_1(document):
    super.jinit_Validation_0()
    self.jfields_MetaValidation()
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
        var jreturnN68808 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68808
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

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var htmlMetaAttributeDataFactory = HtmlMetaAttributeDataFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(HtmlMetaData.getInstance_0().LABEL), self.label)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(htmlMetaAttributeDataFactory.NAME), self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(htmlMetaAttributeDataFactory.HTTP_EQUIV), self.httpEquiv)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(htmlMetaAttributeDataFactory.CONTENT), self.content)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = ModDomHelper.createNameValueNodes_3(document, J.d_toString_0(HtmlMetaData.getInstance_0().NAME), toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

