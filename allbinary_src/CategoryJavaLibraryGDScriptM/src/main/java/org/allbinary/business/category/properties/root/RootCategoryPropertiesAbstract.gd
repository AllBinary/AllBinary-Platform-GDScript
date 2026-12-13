# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root
class_name RootCategoryPropertiesAbstract
extends JObject

const jinterfaces_RootCategoryPropertiesAbstract = " RootCategoryPropertiesInterface "
const jclassname_RootCategoryPropertiesAbstract = "org.allbinary.business.category.properties.root.RootCategoryPropertiesAbstract"
var category = null
var fileName = null

func jfields_RootCategoryPropertiesAbstract():
    self.category = CategoryData.getInstance_0().ROOTCATEGORY
    self.fileName = (J.jstrs((J.jstrs(self.category) + J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP))) + J.jstr(CategoryData.getInstance_0().UNCRYPTED_EXTENSION))
    return self

func jinit_RootCategoryPropertiesAbstract_0():
    super.jinit_JObject_0()
    self.jfields_RootCategoryPropertiesAbstract()
    pass
    return self

func getKey_0():
    return getValue_0()

func getValue_0():
    return self.category

func setValue_1(value):
    JThrowable.jraise(Exception.new().jinit_Exception_1("No Value Allowed"))
    return

func setRootFilePath_1_AbPath(value):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func setRootFilePath_1_String(value):
    JThrowable.jraise(Exception.new().jinit_Exception_1("No Value Allowed"))
    return

func getRootFilePath_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1("No Value Allowed"))
    return J.jnil()

func isRealRoot_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1("No A Real Root"))
    return false

func isRoot_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1("Root but not implemented"))
    return false

func getWebAppPath_1(categoryHierarchyInterface):
    JThrowable.jraise(Exception.new().jinit_Exception_1("Not Root"))
    return J.jnil()

func getPath_1(categoryHierarchyInterface):
    return AbPath.createAbPath_0()

func getFileName_0():
    return self.fileName

func isValid_0():
    return true

func toHashMap_0():
    var categoryHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    categoryHashMap.put_2(CategoryData.getInstance_0().NAME, self.category)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryHashMap

func toVector_0():
    var categoryVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    categoryVector.add_1(self.category)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryVector

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return J.jnil()

