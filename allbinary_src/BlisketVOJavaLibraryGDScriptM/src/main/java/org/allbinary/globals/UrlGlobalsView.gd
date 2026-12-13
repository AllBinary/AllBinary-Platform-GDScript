# Generated Code Do Not Modify
# package org.allbinary.globals
class_name UrlGlobalsView
extends JObject

const jinterfaces_UrlGlobalsView = " DomNodeInterface "
const jclassname_UrlGlobalsView = "org.allbinary.globals.UrlGlobalsView"

func jfields_UrlGlobalsView():
    return self

func jinit_UrlGlobalsView_0():
    super.jinit_JObject_0()
    self.jfields_UrlGlobalsView()
    pass
    return self

func toXmlNode_1(document):
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(UrlGlobalsData.WEBAPPPATH, J.jstaticof(UrlGlobalsView, "URLGLOBALS").getWebappPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, UrlGlobalsData.NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

