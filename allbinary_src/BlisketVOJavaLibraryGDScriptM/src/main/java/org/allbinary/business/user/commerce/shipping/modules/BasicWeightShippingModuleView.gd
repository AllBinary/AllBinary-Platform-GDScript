# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
class_name BasicWeightShippingModuleView
extends BasicWeightShippingModule

const jinterfaces_BasicWeightShippingModuleView = " DomNodeInterface "
const jclassname_BasicWeightShippingModuleView = "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView"
var logUtil = null

func jfields_BasicWeightShippingModuleView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicWeightShippingModuleView_0():
    super.jinit_BasicWeightShippingModule_0()
    self.jfields_BasicWeightShippingModuleView()
    pass
    return self

func isValid_0():
    return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return J.jnil()

func toXmlNode_1(document):
    while true:
        var shippingMethodNode = document.createElement_1(ShippingMethodData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ShippingMethodData.NAME, getName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ShippingMethodData.DESCRIPTION, getDescription_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return shippingMethodNode
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toXmlDoc_0():
    while true:
        var document = DomDocumentHelper.create_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return document
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlDoc", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func view_0():
    while true:
        return self.commonStrings.NOT_IMPLEMENTED
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

