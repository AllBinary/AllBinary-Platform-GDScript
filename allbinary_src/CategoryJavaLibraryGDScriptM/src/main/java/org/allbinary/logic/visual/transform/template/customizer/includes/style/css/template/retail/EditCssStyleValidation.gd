# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
class_name EditCssStyleValidation
extends CssStyleValidation

const jinterfaces_EditCssStyleValidation = " ValidationInterface DomNodeInterface "
const jclassname_EditCssStyleValidation = "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation"

func jfields_EditCssStyleValidation():
    return self

func jinit_EditCssStyleValidation_0():
    super.jinit_CssStyleValidation_0()
    self.jfields_EditCssStyleValidation()
    pass
    return self

func jinit_EditCssStyleValidation_1_Document(document):
    super.jinit_CssStyleValidation_1(document)
    self.jfields_EditCssStyleValidation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_EditCssStyleValidation_1_HashMap(hashMap):
    super.jinit_CssStyleValidation_1(hashMap)
    self.jfields_EditCssStyleValidation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return super.isValid_0()

func validationInfo_0():
    return super.validationInfo_0()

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
    styleNode.appendChild_1(ColorsView.new().jinit_ColorsView_0().toXmlNode_1(document))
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

