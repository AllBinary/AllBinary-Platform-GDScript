# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store.theme
class_name RootStoreThemeCategoryProperties
extends RootStoreCategoryProperties

const jinterfaces_RootStoreThemeCategoryProperties = " "
const jclassname_RootStoreThemeCategoryProperties = "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties"

func jfields_RootStoreThemeCategoryProperties():
    return self

func jinit_RootStoreThemeCategoryProperties_1(transformInfoInterface):
    super.jinit_RootStoreCategoryProperties_1(transformInfoInterface)
    self.jfields_RootStoreThemeCategoryProperties()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_AbPath(transformInfoInterface, abPath):
    super.jinit_RootStoreCategoryProperties_2(transformInfoInterface, abPath)
    self.jfields_RootStoreThemeCategoryProperties()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_Node(transformInfoInterface, node):
    super.jinit_RootStoreCategoryProperties_2(transformInfoInterface, node)
    self.jfields_RootStoreThemeCategoryProperties()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_HashMap(transformInfoInterface, categoryPropertiesHashMap):
    super.jinit_RootStoreCategoryProperties_2(transformInfoInterface, categoryPropertiesHashMap)
    self.jfields_RootStoreThemeCategoryProperties()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initPath_0():
    var transformInfoHttpStoreInterface = self.transformInfoInterface
    var storeFrontInterface = StoreFrontFactory.getInstance_1(transformInfoHttpStoreInterface.getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(storeFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().THEMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var abPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var httpServletRequest = transformInfoHttpStoreInterface.getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.webAppAbPath = AbPath.new().jinit_AbPath_2((J.jstr(httpServletRequest.getContextPath_0()) + J.jstrs(J.d_toString_0(abPath))), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setRootFilePath_1(AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstrs(J.d_toString_0(abPath))), StringUtil.getInstance_0().EMPTY_STRING))
    if JThrowable.any_pending and JThrowable.pending != null: return

