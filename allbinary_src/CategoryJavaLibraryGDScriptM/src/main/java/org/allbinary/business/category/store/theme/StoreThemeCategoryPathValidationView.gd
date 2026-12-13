# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
class_name StoreThemeCategoryPathValidationView
extends StoreThemeCategoryPathView

const jinterfaces_StoreThemeCategoryPathValidationView = " ValidationInterface "
const jclassname_StoreThemeCategoryPathValidationView = "org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView"

func jfields_StoreThemeCategoryPathValidationView():
    return self

func jinit_StoreThemeCategoryPathValidationView_1(categoryInterface):
    super.jinit_StoreThemeCategoryPathView_1(categoryInterface)
    self.jfields_StoreThemeCategoryPathValidationView()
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

