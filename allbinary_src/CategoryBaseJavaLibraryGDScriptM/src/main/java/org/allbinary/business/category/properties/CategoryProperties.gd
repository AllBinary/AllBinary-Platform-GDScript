# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
class_name CategoryProperties
extends JObject

const jinterfaces_CategoryProperties = " CategoryPropertiesInterface "
const jclassname_CategoryProperties = "org.allbinary.business.category.properties.CategoryProperties"
var logUtil = null
var category = null
static var MAXDEPTH = 100
static func jget_MAXDEPTH():
    return MAXDEPTH
static func jset_MAXDEPTH(value):
    MAXDEPTH = value
    return value

func jfields_CategoryProperties():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryProperties_1_String(name):
    super.jinit_JObject_0()
    self.jfields_CategoryProperties()
    self.category = name
    return self

func jinit_CategoryProperties_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_CategoryProperties()
    self.category = CategoryUtil.getNameFromNode_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CategoryProperties_1_HashMap(categoryPropertiesHashMap):
    super.jinit_JObject_0()
    self.jfields_CategoryProperties()
    self.category = J.jnewstring(categoryPropertiesHashMap.get_1(CategoryData.getInstance_0().NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isRealRoot_0():
    return false

func isRoot_0():
    return false

func getKey_0():
    return getValue_0()

func getValue_0():
    return self.category

func getPath_1(categoryHierarchyInterface):
    var abPathData = AbPathData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nextParentCategoryInterface = categoryHierarchyInterface.getParent_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if not J.jsame(self, nextParentCategoryInterface.getProperties_0()):
        var depthIndex = 0
        while (nextParentCategoryInterface != null):
            if nextParentCategoryInterface.getProperties_0().isRealRoot_0():
                break
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if nextParentCategoryInterface.getProperties_0().isRoot_0():
                list.addAt_2(0, J.d_toString_0(nextParentCategoryInterface.getPath_0()))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                pathStringBuffer.delete_2(0, pathStringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                list.addAt_2(0, J.d_toString_0(pathStringBuffer.append_1(abPathData.SEPARATOR).append_1(nextParentCategoryInterface.getProperties_0().getValue_0())))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.jsame(nextParentCategoryInterface, nextParentCategoryInterface.getHierarchy_0().getParent_0()):
                break
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            nextParentCategoryInterface = nextParentCategoryInterface.getHierarchy_0().getParent_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            depthIndex = J.jint(depthIndex + 1)
            if (depthIndex > CategoryProperties.MAXDEPTH):
                JThrowable.jraise(Exception.new().jinit_Exception_1("Probably Major Error"))
                return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pathStringBuffer.delete_2(0, pathStringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pathStringBuffer.append_1(abPathData.SEPARATOR).append_1(getValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            pathStringBuffer.append_1(list.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pathStringBuffer.append_1(abPathData.SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3((J.jstrs("path = ") + J.jstrs(J.d_toString_0(pathStringBuffer))), self, "getPath")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AbPath.new().jinit_AbPath_2(J.d_toString_0(pathStringBuffer), StringUtil.getInstance_0().EMPTY_STRING)

func getFileName_0():
    return (J.jstrs((J.jstr(getValue_0()) + J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP))) + J.jstr(CategoryData.getInstance_0().UNCRYPTED_EXTENSION))

func getWebAppPath_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1("Not Root"))
    return J.jnil()

func setValue_1(value):
    self.category = value

func isValid_0():
    var returnBoolean = false
    if StringValidationUtil.getInstance_0().isValidRequired_3(self.category, 1, AbSqlData.MAXSTRING):
        returnBoolean = true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return returnBoolean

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

