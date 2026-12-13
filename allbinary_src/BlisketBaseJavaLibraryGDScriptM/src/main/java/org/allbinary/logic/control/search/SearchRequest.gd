# Generated Code Do Not Modify
# package org.allbinary.logic.control.search
class_name SearchRequest
extends AbContext

const jinterfaces_SearchRequest = " "
const jclassname_SearchRequest = "org.allbinary.logic.control.search.SearchRequest"
var xslFile = null
var pageName = null
var contentType = null
var searchParams = null
var storeFront = null

func jfields_SearchRequest():
    return self

func jinit_SearchRequest_6(storeFront, searchParams, xslFile, contentType, propertiesHashMap, pageContext):
    super.jinit_AbContext_2(propertiesHashMap, pageContext)
    self.jfields_SearchRequest()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFront = storeFront
    self.searchParams = searchParams
    self.xslFile = xslFile
    self.pageName = self.pageName
    self.contentType = contentType
    return self

func setStoreFront_1(storeFront):
    self.storeFront = storeFront

func setParams_1(searchParams):
    self.searchParams = searchParams

func setXslFile_1(value):
    self.xslFile = value

func setFileBaseName_1(value):
    self.pageName = value

func setContentType_1(value):
    self.contentType = value

func getStoreFront_0():
    return self.storeFront

func getParams_0():
    return self.searchParams

func getXslFile_0():
    return self.xslFile

func getFileBaseName_0():
    return self.pageName

func getContentType_0():
    return self.contentType

func getFileBaseNameNode_1(document):
    return ModDomHelper.createNameValueNodes_3(document, SearchData.FILENAME, getFileBaseName_0())

