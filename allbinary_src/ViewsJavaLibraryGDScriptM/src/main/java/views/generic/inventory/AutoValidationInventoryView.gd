# Generated Code Do Not Modify
# package views.generic.inventory
class_name AutoValidationInventoryView
extends InventoryView

const jinterfaces_AutoValidationInventoryView = " ValidationComponentInterface "
const jclassname_AutoValidationInventoryView = "views.generic.inventory.AutoValidationInventoryView"

func jfields_AutoValidationInventoryView():
    return self

func jinit_AutoValidationInventoryView_1(transformInfoInterface):
    super.jinit_InventoryView_1(transformInfoInterface)
    self.jfields_AutoValidationInventoryView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return true

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

