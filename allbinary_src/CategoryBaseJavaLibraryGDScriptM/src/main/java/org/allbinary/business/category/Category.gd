# Generated Code Do Not Modify
# package org.allbinary.business.category
class_name Category
extends JObject

const jinterfaces_Category = " CategoryInterface "
const jclassname_Category = "org.allbinary.business.category.Category"
var logUtil = null
var commonStrings = null
var categoryHierarchyInterface = null
var categoryPropertiesInterface = null
var childCategoryVector = null
var typeVector = null
var PROPERTIES = null
var CATEGORY = null
static var NOT_ROOT = "This is not the root so it has no file path."
static func jget_NOT_ROOT():
    return NOT_ROOT
static func jset_NOT_ROOT(value):
    NOT_ROOT = value
    return value

func jfields_Category():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.childCategoryVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.typeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.PROPERTIES = 1
    self.CATEGORY = 0
    return self

func jinit_Category_1(categoryPropertiesFactoryInterface):
    super.jinit_JObject_0()
    self.jfields_Category()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, "Category(CategoryPropertiesFactoryInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryHierarchyInterface = CategoryHierarchy.new().jinit_CategoryHierarchy_2(self, self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Category_2(categoryPropertiesFactoryInterface, level):
    super.jinit_JObject_0()
    self.jfields_Category()
    self.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryHierarchyInterface = CategoryHierarchy.new().jinit_CategoryHierarchy_3(self, self, level)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface):
    super.jinit_JObject_0()
    self.jfields_Category()
    self.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryHierarchyInterface = CategoryHierarchy.new().jinit_CategoryHierarchy_2(rootCategoryInterface, parentCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getKey_0():
    return self.categoryPropertiesInterface.getKey_0()

func getRootFilePath_0():
    var rootAbPath = AbPath.new().jinit_AbPath_2(Category.NOT_ROOT, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var categoryInterface = self.categoryHierarchyInterface.getRoot_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if categoryInterface.getProperties_0().isRoot_0():
        var rootCategoryPropertiesInterface = categoryInterface.getProperties_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        rootAbPath = rootCategoryPropertiesInterface.getRootFilePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rootAbPath

func getFilePath_0():
    return AbPath.new().jinit_AbPath_2((J.jstrs(J.d_toString_0(getRootFilePath_0())) + J.jstrs(J.d_toString_0(getProperties_0().getPath_1(getHierarchy_0())))), getProperties_0().getFileName_0())

func getWebAppPath_0():
    var categoryInterface = self.categoryHierarchyInterface.getRoot_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryInterface.getProperties_0().getWebAppPath_0()

func getPath_0():
    return self.categoryPropertiesInterface.getPath_1(self.categoryHierarchyInterface)

func addChildProperty_1(categoryPropertiesInterface):
    self.typeVector.add_1(self.PROPERTIES)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return self.childCategoryVector.add_1(categoryPropertiesInterface)

func addChild_1(categoryInterface):
    removeDuplicateChild_1(categoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3("adding", self, "addChild")
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var childCategoryHierarchyInterface = categoryInterface.getHierarchy_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    childCategoryHierarchyInterface.setParent_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    childCategoryHierarchyInterface.setRoot_1(getHierarchy_0().getRoot_0())
    if JThrowable.any_pending and JThrowable.pending != null: return false
    categoryInterface.setHierarchy_1(childCategoryHierarchyInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    self.typeVector.add_1(self.CATEGORY)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return self.childCategoryVector.add_1(categoryInterface)

func getChildNodes_0():
    return self.childCategoryVector

func removeChild_1(categoryInterface):
    var removalVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var bool_return = false
    var size = self.childCategoryVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            if J.jsame(self.CATEGORY, self.typeVector.get_1(index)):
                var anyType = self.childCategoryVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var currentCategoryInterface = anyType
                if (J.d_compareTo_1(currentCategoryInterface.getProperties_0().getValue_0(), categoryInterface.getProperties_0().getValue_0()) == 0):
                    removalVector.add_1(currentCategoryInterface)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    bool_return = true
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    removal_1(removalVector)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return bool_return

func removal_1(removalVector):
    var removalSize = removalVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < removalSize):
            var anyType = removalVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var objectIndex = self.childCategoryVector.indexOf_1(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.typeVector.remove_1(objectIndex)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.childCategoryVector.remove_1(objectIndex)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeDuplicateChild_1(categoryInterface):
    var removalVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var bool_return = false
    var size = self.childCategoryVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            var anyType = self.childCategoryVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if J.jsame(self.PROPERTIES, self.typeVector.get_1(index)):
                var categoryPropertiesInterface = anyType
                if (J.d_compareTo_1(categoryInterface.getProperties_0().getValue_0(), categoryPropertiesInterface.getValue_0()) == 0):
                    removalVector.add_1(categoryPropertiesInterface)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    bool_return = true
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return false
            elif J.jsame(self.CATEGORY, self.typeVector.get_1(index)):
                var existingCategoryInterface = anyType
                var categoryPropertiesInterface = existingCategoryInterface.getProperties_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (J.d_compareTo_1(categoryInterface.getProperties_0().getValue_0(), categoryPropertiesInterface.getValue_0()) == 0):
                    removalVector.add_1(existingCategoryInterface)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    bool_return = true
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    removal_1(removalVector)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return bool_return

func isLeaf_0():
    if (self.childCategoryVector == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Category Error"))
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (self.childCategoryVector.size_0() == 0):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getProperties_0():
    return self.categoryPropertiesInterface

func setProperties_1(categoryPropertiesInterface):
    self.categoryPropertiesInterface = categoryPropertiesInterface

func getHierarchy_0():
    return self.categoryHierarchyInterface

func setHierarchy_1(categoryHierarchyInterface):
    self.categoryHierarchyInterface = categoryHierarchyInterface

func isValid_0():
    if (not J.d_booleanValue_0(self.categoryPropertiesInterface.isValid_0())):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.childCategoryVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var anyType = self.childCategoryVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.jsame(self.PROPERTIES, self.typeVector.get_1(index)):
                var categoryPropertiesInterface = anyType
                if (not J.d_booleanValue_0(categoryPropertiesInterface.isValid_0())):
                    return false
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            elif J.jsame(self.CATEGORY, self.typeVector.get_1(index)):
                var categoryInterface = anyType
                if (not J.d_booleanValue_0(categoryInterface.isValid_0())):
                    return false
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return J.jnil()

func toHashMap_0():
    var categoryHashMap = self.categoryPropertiesInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryHashMap

func toVector_0():
    var categoryVector = self.categoryPropertiesInterface.toVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    categoryVector.add_1(self.childCategoryVector)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryVector

func log_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("Category Name: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.categoryPropertiesInterface.getValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nPath = ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_toString_0(getPath_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nFile Path: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_toString_0(getFilePath_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "log()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

