# Generated Code Do Not Modify
# package org.allbinary.logic.control.search
class_name TableSearchRequest
extends JObject

const jinterfaces_TableSearchRequest = " "
const jclassname_TableSearchRequest = "org.allbinary.logic.control.search.TableSearchRequest"
var xslFile = null
var pageName = null
var contentType = null
var keywords = null
var searchParams = null

func jfields_TableSearchRequest():
    return self

func jinit_TableSearchRequest_4(keywords, searchParams, xslFile, contentType):
    super.jinit_JObject_0()
    self.jfields_TableSearchRequest()
    self.keywords = keywords
    self.searchParams = searchParams
    self.xslFile = xslFile
    self.pageName = self.pageName
    self.contentType = contentType
    return self

func setKeywords_1(value):
    self.keywords = value

func setParams_1(searchParams):
    self.searchParams = searchParams

func setXslFile_1(value):
    self.xslFile = value

func setFileBaseName_1(value):
    self.pageName = value

func setContentType_1(value):
    self.contentType = value

func getKeywords_0():
    return self.keywords

func getParams_0():
    return self.searchParams

func getXslFile_0():
    var path = (J.jstrs((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH))) + J.jstrs(self.xslFile))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return path

func getFileBaseName_0():
    return self.pageName

func getContentType_0():
    return self.contentType

func getFileBaseNameNode_1(document):
    return ModDomHelper.createNameValueNodes_3(document, SearchData.FILENAME, getFileBaseName_0())

