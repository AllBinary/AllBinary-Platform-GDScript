# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
class_name CategoryPrivateTree
extends JObject

const jinterfaces_CategoryPrivateTree = " "
const jclassname_CategoryPrivateTree = "org.allbinary.data.tree.category.CategoryPrivateTree"
var logUtil = null
var categoryFactoryInterface = null

func jfields_CategoryPrivateTree():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryPrivateTree_1(categoryFactoryInterface):
    super.jinit_JObject_0()
    self.jfields_CategoryPrivateTree()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryFactoryInterface = categoryFactoryInterface
    return self

func save_1(categoryInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
        self.logUtil.putF_3((J.jstrs("Saving Category File: ") + J.jstr(categoryInterface.getFilePath_0())), self, "save()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var document = CategoryComponent.new().jinit_CategoryComponent_1(categoryInterface).toXmlDoc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var cryptFileWriter = CryptFileWriter.new().jinit_CryptFileWriter_2(CategoryData.getInstance_0().UNCRYPTED_EXTENSION, CategoryData.getInstance_0().ENCRYPTED_EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    cryptFileWriter.write_2(categoryInterface.getFilePath_0(), document)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
        self.logUtil.putF_3("end", self, "save()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func delete_1(categoryInterface):
    if categoryInterface.isLeaf_0():
        var categoryFile = AbFile.createAbFileFromAbPath_1(categoryInterface.getFilePath_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if categoryFile.delete_0():
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3((J.jstrs("Removed: ") + J.jstr(categoryInterface.getFilePath_0())), self, "delete(CategoryInterface)")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3("Not a leaf unable to remove", self, "delete(CategoryInterface)")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

