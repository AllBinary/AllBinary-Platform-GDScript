# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
class_name StoreThemeCategoryValidationView
extends StoreThemeCategoryView

const jinterfaces_StoreThemeCategoryValidationView = " ValidationInterface "
const jclassname_StoreThemeCategoryValidationView = "org.allbinary.business.category.store.theme.StoreThemeCategoryValidationView"

func jfields_StoreThemeCategoryValidationView():
    return self

func jinit_StoreThemeCategoryValidationView_1(categoryInterface):
    super.jinit_StoreThemeCategoryView_1(categoryInterface)
    self.jfields_StoreThemeCategoryValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return true

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return "Error"

