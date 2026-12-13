# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
class_name CategoryPropertiesView
extends JObject

const jinterfaces_CategoryPropertiesView = " DomNodeInterface "
const jclassname_CategoryPropertiesView = "org.allbinary.business.category.properties.CategoryPropertiesView"
var categoryPropertiesInterface = null

func jfields_CategoryPropertiesView():
    return self

func jinit_CategoryPropertiesView_1(categoryPropertiesInterface):
    super.jinit_JObject_0()
    self.jfields_CategoryPropertiesView()
    self.categoryPropertiesInterface = categoryPropertiesInterface
    return self

func toXmlNode_1(document):
    var categoryNode = document.createElement_1(CategoryData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newCategoryNode = categoryNode
    newCategoryNode.setAttribute_2(CategoryData.getInstance_0().LABEL, self.categoryPropertiesInterface.getValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryNode

