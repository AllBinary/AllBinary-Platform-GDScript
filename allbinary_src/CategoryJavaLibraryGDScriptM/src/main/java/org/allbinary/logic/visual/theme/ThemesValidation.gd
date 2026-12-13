# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
class_name ThemesValidation
extends Validation

const jinterfaces_ThemesValidation = " DomNodeInterface "
const jclassname_ThemesValidation = "org.allbinary.logic.visual.theme.ThemesValidation"
var themeVector = null

func jfields_ThemesValidation():
    return self

func jinit_ThemesValidation_0():
    super.jinit_Validation_0()
    self.jfields_ThemesValidation()
    self.themeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ThemesValidation_1_Node(node):
    super.jinit_Validation_0()
    self.jfields_ThemesValidation()
    pass
    return self

func jinit_ThemesValidation_1_HashMap(hashMap):
    super.jinit_Validation_0()
    self.jfields_ThemesValidation()
    pass
    return self

func isValid_0():
    return true

func validationInfo_0():
    return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func toXmlNode_1(document):
    var node = document.createElement_1(ThemesData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.themeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var themeDomNodeInterface = self.themeVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(themeDomNodeInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

