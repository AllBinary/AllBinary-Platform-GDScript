# Generated Code Do Not Modify
# package org.allbinary.business.category
class_name CategoryView
extends JObject

const jinterfaces_CategoryView = " DomNodeInterface "
const jclassname_CategoryView = "org.allbinary.business.category.CategoryView"
var logUtil = null
var categoryInterface = null

func jfields_CategoryView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryView_1(categoryInterface):
    super.jinit_JObject_0()
    self.jfields_CategoryView()
    self.categoryInterface = categoryInterface
    return self

func getCategoryInterface_0():
    return self.categoryInterface

func toXmlNode_1(document):
    var node = document.createElement_1(CategoryData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var childCategoryVector = self.categoryInterface.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3((J.jstrs("Number Of Children: ") + J.jstr(childCategoryVector.size_0())), self, "toXmlNode")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = childCategoryVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var anyType = childCategoryVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var categoryPropertiesInterface = null
            if InterfaceUtil.isImplemented_2("CategoryPropertiesInterface", anyType):
                categoryPropertiesInterface = anyType
            elif InterfaceUtil.isImplemented_2("CategoryInterface", anyType):
                var categoryInterface = anyType
                categoryPropertiesInterface = categoryInterface.getProperties_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                var isImpl = InterfaceUtil.viewAll_2(J.d_getClass_0(anyType), CommonSeps.getInstance_0().NEW_LINE)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs((J.jstrs("CategoryView found unknown object.\n") + J.jstrs("Show Testing:"))) + J.jstrs(isImpl))))
                return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var childCategoryNode = CategoryPropertiesView.new().jinit_CategoryPropertiesView_1(categoryPropertiesInterface).toXmlNode_1(document)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(childCategoryNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

