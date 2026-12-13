# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store
class_name RootStoreCategoryProperties
extends JObject

const jinterfaces_RootStoreCategoryProperties = " RootCategoryPropertiesInterface CategoryPropertiesInterface "
const jclassname_RootStoreCategoryProperties = "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties"
var logUtil = null
var pathData = null
var fileAbPath = null
var abPath = null
var category = null
var isRealRoot = false
var webAppAbPath = null
var transformInfoInterface = null

func jfields_RootStoreCategoryProperties():
    self.logUtil = LogUtil.getInstance_0()
    self.pathData = AbPathData.getInstance_0()
    return self

func jinit_RootStoreCategoryProperties_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryProperties()
    self.transformInfoInterface = transformInfoInterface
    self.abPath = AbPath.createAbPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.category = CategoryData.getInstance_0().ROOTCATEGORY
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isRealRoot = true
    initPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreCategoryProperties_2_TransformInfoInterface_AbPath(transformInfoInterface, categoryAbPath):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryProperties()
    self.transformInfoInterface = transformInfoInterface
    self.abPath = categoryAbPath
    self.category = self.pathData.getNameFromPath_1(J.d_toString_0(categoryAbPath))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if StringValidationUtil.getInstance_0().isEmpty_1(self.category):
        self.isRealRoot = true
        self.category = CategoryData.getInstance_0().ROOTCATEGORY
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreCategoryProperties_2_TransformInfoInterface_Node(transformInfoInterface, node):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryProperties()
    self.transformInfoInterface = transformInfoInterface
    var categoryPath = CategoryUtil.getNameFromNode_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abPath = AbPath.new().jinit_AbPath_2(categoryPath, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.category = self.pathData.getNameFromPath_1(categoryPath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if StringValidationUtil.getInstance_0().isEmpty_1(self.category):
        self.isRealRoot = true
        self.category = CategoryData.getInstance_0().ROOTCATEGORY
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreCategoryProperties_2_TransformInfoInterface_HashMap(transformInfoInterface, categoryPropertiesHashMap):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryProperties()
    self.transformInfoInterface = transformInfoInterface
    var categoryPath = J.jnewstring(categoryPropertiesHashMap.get_1(CategoryData.getInstance_0().NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abPath = AbPath.new().jinit_AbPath_2(categoryPath, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.category = self.pathData.getNameFromPath_1(categoryPath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if StringValidationUtil.getInstance_0().isEmpty_1(self.category):
        self.isRealRoot = true
        self.category = CategoryData.getInstance_0().ROOTCATEGORY
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initPath_0():
    var transformInfoHttpStoreInterface = self.transformInfoInterface
    var storeFrontInterface = StoreFrontFactory.getInstance_1(transformInfoHttpStoreInterface.getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var postPath = (storeFrontInterface.getCurrentHostNamePath_0() + storeFrontInterface.getCategoryPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var httpServletRequest = transformInfoHttpStoreInterface.getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.webAppAbPath = AbPath.new().jinit_AbPath_2((J.jstr(httpServletRequest.getContextPath_0()) + J.jstrs(postPath)), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setRootFilePath_1(AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstrs(postPath)), StringUtil.getInstance_0().EMPTY_STRING))
    if JThrowable.any_pending and JThrowable.pending != null: return

func isRealRoot_0():
    return self.isRealRoot

func isRoot_0():
    return true

func getKey_0():
    return getValue_0()

func setPath_1(path):
    self.abPath = path

func setRootFilePath_1(value):
    self.fileAbPath = value

func getRootFilePath_0():
    return self.fileAbPath

func getValue_0():
    return self.category

func getWebAppPath_0():
    return self.webAppAbPath

func getPath_1(categoryHierarchyInterface):
    return self.abPath

func getFileName_0():
    return (J.jstrs((J.jstr(getValue_0()) + J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP))) + J.jstr(CategoryData.getInstance_0().UNCRYPTED_EXTENSION))

func setValue_1(value):
    self.category = value

func isValid_0():
    return true

func toHashMap_0():
    var categoryHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    categoryHashMap.put_2(CategoryData.getInstance_0().NAME, getValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryHashMap

func toVector_0():
    var categoryVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    categoryVector.add_1(getValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryVector

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return J.jnil()

func log_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("filePath = ").append_1(J.d_toString_0(self.fileAbPath)).append_1("\npath = ").append_1(J.d_toString_0(self.abPath)).append_1("\ncategory = ").append_1(self.category)), self, "log()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

