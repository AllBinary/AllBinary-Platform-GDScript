# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
class_name CategoryLoader
extends CategoryModifierTree

const jinterfaces_CategoryLoader = " CategoryLoaderInterface "
const jclassname_CategoryLoader = "org.allbinary.data.tree.category.CategoryLoader"
var logUtil = null

func jfields_CategoryLoader():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryLoader_1(categoryFactoryInterface):
    super.jinit_CategoryModifierTree_1(categoryFactoryInterface)
    self.jfields_CategoryLoader()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3(self.commonStrings.START, self, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getDoc_1(categoryInterface):
    while true:
        if (categoryInterface.getProperties_0().getPath_1(categoryInterface.getHierarchy_0()) != null):
            if (categoryInterface.getHierarchy_0().getLevel_0() == 1):
                var rootAbFile = AbFile.createAbFileFromAbPath_1(categoryInterface.getRootFilePath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (not rootAbFile.isDirectory_0()):
                    rootAbFile.mkdirs_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (not rootAbFile.isDirectory_0()):
                        JThrowable.jraise(Exception.new().jinit_Exception_1("Could Not Create Directory"))
                        break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    save_1(categoryInterface)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var fileAbPath = categoryInterface.getFilePath_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cryptFileReader = CryptFileReader.new().jinit_CryptFileReader_2(CategoryData.getInstance_0().UNCRYPTED_EXTENSION, CategoryData.getInstance_0().ENCRYPTED_EXTENSION)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var document = DomDocumentHelper.create_1(cryptFileReader.get_1(fileAbPath))
            if JThrowable.any_pending and JThrowable.pending != null: break
            return document
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("Null Category"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            while true:
                categoryInterface.log_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e2 = JThrowable.take()
                self.logUtil.put_4("Could Not Log Category", self, "getDoc", e)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "getDoc", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func get_1_CategoryInterface(categoryInterface):
    while true:
        var document = getDoc_1(categoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryNode = DomSearchHelper.getNode_2(CategoryData.getInstance_0().NAME, document.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69688 = addProperties_2(categoryInterface, categoryNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69688
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func get_1_Document(document):
    while true:
        var categoryNode = DomSearchHelper.getNode_2(CategoryData.getInstance_0().NAME, document.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var loadedCategoryInterface = self.categoryFactoryInterface.getRootInstanceFromNode_1(categoryNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70117 = addProperties_2(loadedCategoryInterface, categoryNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70117
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getAll_1_CategoryInterface(categoryInterface):
    while true:
        var document = getDoc_1(categoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70452 = getAll_1_Document(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70452
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getAll_1_Document(document):
    while true:
        var categoryNode = DomSearchHelper.getNode_2(CategoryData.getInstance_0().NAME, document.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var loadedCategoryInterface = self.categoryFactoryInterface.getRootInstanceFromNode_1(categoryNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70865 = addProperties_2(loadedCategoryInterface, categoryNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70865
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getAll_2(parentCategoryInterface, categoryNodeList):
    while true:
        if (categoryNodeList != null):
            if true:
                var index = 0
                while (index < categoryNodeList.getLength_0()):
                    var categoryNode = categoryNodeList.item_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if ((categoryNode != null) and (J.d_compareTo_1(categoryNode.getNodeName_0(), CategoryData.getInstance_0().NAME) == 0)):
                        var categoryInterface = self.categoryFactoryInterface.getInstance_3(parentCategoryInterface.getHierarchy_0().getRoot_0(), parentCategoryInterface, categoryNode)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        parentCategoryInterface.addChild_1(categoryInterface)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return parentCategoryInterface
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addProperties_2(loadedCategoryInterface, categoryNodeList):
    while true:
        if (categoryNodeList != null):
            if true:
                var index = 0
                while (index < categoryNodeList.getLength_0()):
                    var categoryNode = categoryNodeList.item_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if ((categoryNode != null) and (J.d_compareTo_1(categoryNode.getNodeName_0(), CategoryData.getInstance_0().NAME) == 0)):
                        var categoryPropertiesInterface = CategoryProperties.new().jinit_CategoryProperties_1(categoryNode)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        loadedCategoryInterface.addChildProperty_1(categoryPropertiesInterface)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return loadedCategoryInterface
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

