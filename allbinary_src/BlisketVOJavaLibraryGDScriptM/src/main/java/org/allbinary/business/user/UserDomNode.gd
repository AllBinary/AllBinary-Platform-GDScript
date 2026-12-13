# Generated Code Do Not Modify
# package org.allbinary.business.user
class_name UserDomNode
extends JObject

const jinterfaces_UserDomNode = " DomNodeInterface "
const jclassname_UserDomNode = "org.allbinary.business.user.UserDomNode"
var dataMappingInterface = null

func jfields_UserDomNode():
    return self

func jinit_UserDomNode_1(dataMappingInterface):
    super.jinit_JObject_0()
    self.jfields_UserDomNode()
    self.dataMappingInterface = dataMappingInterface
    return self

func toXmlNode_1(document):
    var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = self.dataMappingInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().LASTMODIFIED, EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().ENCRYPTION, EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(UserData.PASSWORD, EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNameValueNodes_3(document, UserData.NAME, hashMap)

func toXmlDoc_0():
    return J.jnil()

func view_0():
    return J.jnil()

