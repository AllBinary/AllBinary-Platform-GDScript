# Generated Code Do Not Modify
# package org.allbinary.business.category.hierarchy
class_name CategoryHierarchy
extends JObject

const jinterfaces_CategoryHierarchy = " CategoryHierarchyInterface "
const jclassname_CategoryHierarchy = "org.allbinary.business.category.hierarchy.CategoryHierarchy"
var rootCategoryInterface = null
var parentCategoryInterface = null
var level = 0

func jfields_CategoryHierarchy():
    return self

func jinit_CategoryHierarchy_2(rootCategoryInterface, parentCategoryInterface):
    super.jinit_JObject_0()
    self.jfields_CategoryHierarchy()
    self.level = 0
    setRoot_1(rootCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setParent_1(parentCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_int(rootCategoryInterface, parentCategoryInterface, level):
    super.jinit_JObject_0()
    self.jfields_CategoryHierarchy()
    self.level = level
    setRoot_1(rootCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setParent_1(parentCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_HashMap(rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap):
    super.jinit_JObject_0()
    self.jfields_CategoryHierarchy()
    var levelString = StringUtil.getInstance_0().getNonNull_1(categoryPropertiesHashMap.get_1(CategoryData.getInstance_0().LEVEL))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.level = J.d_intValue_0(Integer.valueOf_1(levelString))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setRoot_1(rootCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setParent_1(parentCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getLevel_0():
    return self.level

func getLevelString_0():
    return Integer.toString_1(self.level)

func setLevel_1(level):
    self.level = level

func setParent_1(categoryInterface):
    self.parentCategoryInterface = categoryInterface

func setRoot_1(categoryInterface):
    self.rootCategoryInterface = categoryInterface

func getRoot_0():
    return self.rootCategoryInterface

func getParent_0():
    return self.parentCategoryInterface

