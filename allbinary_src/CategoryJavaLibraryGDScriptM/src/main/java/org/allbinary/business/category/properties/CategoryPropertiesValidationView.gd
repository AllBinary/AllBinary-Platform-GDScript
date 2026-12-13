# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
class_name CategoryPropertiesValidationView
extends CategoryPropertiesView

const jinterfaces_CategoryPropertiesValidationView = " ValidationInterface "
const jclassname_CategoryPropertiesValidationView = "org.allbinary.business.category.properties.CategoryPropertiesValidationView"
var logUtil = null

func jfields_CategoryPropertiesValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryPropertiesValidationView_1(categoryPropertiesInterface):
    super.jinit_CategoryPropertiesView_1(categoryPropertiesInterface)
    self.jfields_CategoryPropertiesValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return self.categoryPropertiesInterface.isValid_0()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.categoryPropertiesInterface.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67473 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67473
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

