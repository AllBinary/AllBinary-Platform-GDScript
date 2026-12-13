# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
class_name CategoryModifierTree
extends CategoryPrivateTree

const jinterfaces_CategoryModifierTree = " CategoryModifierTreeInterface "
const jclassname_CategoryModifierTree = "org.allbinary.data.tree.category.CategoryModifierTree"
var logUtil = null
var commonStrings = null
var directory = null

func jfields_CategoryModifierTree():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.directory = Directory.getInstance_0()
    return self

func jinit_CategoryModifierTree_1(categoryFactoryInterface):
    super.jinit_CategoryPrivateTree_1(categoryFactoryInterface)
    self.jfields_CategoryModifierTree()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3(self.commonStrings.START, self, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_2(parentCategoryInterface, newChildCategoryInterface):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
            self.logUtil.putF_3("Inserting", self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.d_booleanValue_0(parentCategoryInterface.isValid_0()):
            parentCategoryInterface.addChild_1(newChildCategoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var directoryToBeCreatedAbPath = AbPath.new().jinit_AbPath_2((J.jstrs(J.d_toString_0(newChildCategoryInterface.getRootFilePath_0())) + J.jstrs(J.d_toString_0(newChildCategoryInterface.getPath_0()))), StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.directory.create_1(directoryToBeCreatedAbPath)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
                self.logUtil.putF_3("Saving", self, "insert()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            save_1(parentCategoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            save_1(newChildCategoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("Will Not Add Null Category"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "insert", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func delete_2(parentCategoryInterface, existingChildCategoryInterface):
    while true:
        if J.d_booleanValue_0(parentCategoryInterface.isValid_0()):
            parentCategoryInterface.addChild_1(existingChildCategoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var directoryToBeDeletedAbPath = AbPath.new().jinit_AbPath_2((J.jstrs(J.d_toString_0(existingChildCategoryInterface.getRootFilePath_0())) + J.jstrs(J.d_toString_0(existingChildCategoryInterface.getPath_0()))), StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            delete_1(existingChildCategoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            parentCategoryInterface.removeChild_1(existingChildCategoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            save_1(parentCategoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.directory.remove_1(directoryToBeDeletedAbPath)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("Will Not Add Null Category"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

