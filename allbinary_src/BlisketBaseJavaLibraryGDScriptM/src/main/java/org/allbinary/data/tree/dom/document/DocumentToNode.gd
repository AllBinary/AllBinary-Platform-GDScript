# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
class_name DocumentToNode
extends JObject

const jinterfaces_DocumentToNode = " "
const jclassname_DocumentToNode = "org.allbinary.data.tree.dom.document.DocumentToNode"
static var XMLROOT = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
static func jget_XMLROOT():
    return XMLROOT
static func jset_XMLROOT(value):
    XMLROOT = value
    return value
static var XMLROOTSTART = "<?xml"
static func jget_XMLROOTSTART():
    return XMLROOTSTART
static func jset_XMLROOTSTART(value):
    XMLROOTSTART = value
    return value
static var XMLROOTEND = "?>"
static func jget_XMLROOTEND():
    return XMLROOTEND
static func jset_XMLROOTEND(value):
    XMLROOTEND = value
    return value
static var XMLJSPROOTSTART = "<jsp:root"
static func jget_XMLJSPROOTSTART():
    return XMLJSPROOTSTART
static func jset_XMLJSPROOTSTART(value):
    XMLJSPROOTSTART = value
    return value
static var XMLEND = ">"
static func jget_XMLEND():
    return XMLEND
static func jset_XMLEND(value):
    XMLEND = value
    return value
static var XMLJSPROOTENDSTART = "</jsp:root"
static func jget_XMLJSPROOTENDSTART():
    return XMLJSPROOTENDSTART
static func jset_XMLJSPROOTENDSTART(value):
    XMLJSPROOTENDSTART = value
    return value

func jfields_DocumentToNode():
    return self

func jinit_DocumentToNode_0():
    super.jinit_JObject_0()
    self.jfields_DocumentToNode()
    pass
    return self

static func convertDocumentToNodeString_1(documentString):
    documentString = DocumentToNode.remove_3(documentString, DocumentToNode.XMLJSPROOTSTART, DocumentToNode.XMLEND)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    documentString = DocumentToNode.remove_3(documentString, DocumentToNode.XMLJSPROOTENDSTART, DocumentToNode.XMLEND)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var replaceXmlRoot = Replace.new().jinit_Replace_2(DocumentToNode.XMLROOT, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return replaceXmlRoot.all_1(documentString)

static func removeXmlDefinitionFromDocumentString_1(documentString):
    return DocumentToNode.remove_3(documentString, DocumentToNode.XMLROOTSTART, DocumentToNode.XMLROOTEND)

static func remove_3(documentString, start, end):
    var startIndex = [0]
    while true:
        startIndex[0] = J.s_indexOf_1(documentString, start)
        if not (((startIndex[0]) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))): break
        if (startIndex[0] >= 0):
            var endIndex = J.s_indexOf_2(documentString, end, startIndex[0])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (endIndex >= 0):
                var startString = J.s_substring_2(documentString, 0, startIndex[0])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var resultString = J.s_substring_1(documentString, (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                return (J.jstrs(startString) + J.jstrs(resultString))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return documentString

