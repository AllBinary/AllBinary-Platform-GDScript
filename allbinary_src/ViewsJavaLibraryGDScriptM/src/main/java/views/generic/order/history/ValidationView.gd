# Generated Code Do Not Modify
# package views.generic.order.history
class_name ValidationView
extends OrderHistoryView

const jinterfaces_ValidationView = " ValidationComponentInterface "
const jclassname_ValidationView = "views.generic.order.history.ValidationView"

func jfields_ValidationView():
    return self

func jinit_ValidationView_1(transformInfoInterface):
    super.jinit_OrderHistoryView_1(transformInfoInterface)
    self.jfields_ValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return true

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return MESSAGES.CONTACTADMIN

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

