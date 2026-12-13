# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta
class_name MetasValidation
extends Validation

const jinterfaces_MetasValidation = " DomNodeInterface "
const jclassname_MetasValidation = "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetasValidation"
var logUtil = null
var storeFrontInterface = null
var metaValidationVector = null

func jfields_MetasValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MetasValidation_1_String(storeName):
    super.jinit_Validation_0()
    self.jfields_MetasValidation()
    self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.metaValidationVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var contentValue = (J.jstrs(self.storeFrontInterface.getName_0()) + J.jstrs(" E-Commerce Site"))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var keywordsMetaValidation = MetaValidation.new().jinit_MetaValidation_4(HtmlMetaAttributeDataFactory.getInstance_0().NAME, "Keywords", HtmlMetaAttributeValuesData.getInstance_0().KEYWORDS, contentValue)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var abstractMetaValidation = MetaValidation.new().jinit_MetaValidation_4(HtmlMetaAttributeDataFactory.getInstance_0().NAME, "Abstract", HtmlMetaAttributeValuesData.getInstance_0().ABSTRACT, contentValue)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var descriptionMetaValidation = MetaValidation.new().jinit_MetaValidation_4(HtmlMetaAttributeDataFactory.getInstance_0().NAME, "Description", HtmlMetaAttributeValuesData.getInstance_0().DESCRIPTION, contentValue)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.metaValidationVector.add_1(keywordsMetaValidation)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.metaValidationVector.add_1(abstractMetaValidation)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.metaValidationVector.add_1(descriptionMetaValidation)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_MetasValidation_1_Document(document):
    super.jinit_Validation_0()
    self.jfields_MetasValidation()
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
        var jreturnN69116 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69116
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
    var node = document.createElement_1(HtmlMetasData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var metaArray = self.metaValidationVector.toArrayType_1(J.jnewarray(self.metaValidationVector.size_0(), null))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(metaArray)
    if true:
        var i = 0
        while (i < size):
            var metaValidation = metaArray[i]
            node.appendChild_1(metaValidation.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

