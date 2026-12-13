# Generated Code Do Not Modify
# package views.generic.inventory
class_name AutoSearchValidationInventoryView
extends InventorySearch

const jinterfaces_AutoSearchValidationInventoryView = " "
const jclassname_AutoSearchValidationInventoryView = "views.generic.inventory.AutoSearchValidationInventoryView"

func jfields_AutoSearchValidationInventoryView():
    return self

func jinit_AutoSearchValidationInventoryView_1(searchRequest):
    super.jinit_InventorySearch_1(searchRequest)
    self.jfields_AutoSearchValidationInventoryView()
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

