# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
class_name GenericProfileAction
extends JObject

const jinterfaces_GenericProfileAction = " DomNodeInterface "
const jclassname_GenericProfileAction = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction"
var logUtil = null
var name = null
var genericProfileActionScript = null
var genericProfileActionJPanel = null

func jfields_GenericProfileAction():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericProfileAction_2(genericProfileActionJPanel, node):
    super.jinit_JObject_0()
    self.jfields_GenericProfileAction()
    var actionNameNode = DomSearchHelper.getNode_2(GenericProfileActionData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionNameNode != null):
        self.name = DomNodeHelper.getTextNodeValue_1(actionNameNode)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Profile Action Name Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setGenericProfileActionScript_1(GenericProfileActionScript.new().jinit_GenericProfileActionScript_2(self.genericProfileActionJPanel, node))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GenericProfileAction_1(name):
    super.jinit_JObject_0()
    self.jfields_GenericProfileAction()
    self.name = name
    setGenericProfileActionScript_1(GenericProfileActionScript.new().jinit_GenericProfileActionScript_1(self.genericProfileActionJPanel))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(GenericProfileActionData.NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = ModDomHelper.createNodeWithValueNodes_3(document, GenericProfileActionData.NAME, toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(getGenericProfileActionScript_0().toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func getGenericProfileActionScript_0():
    return self.genericProfileActionScript

func setGenericProfileActionScript_1(genericProfileActionScript):
    self.genericProfileActionScript = genericProfileActionScript

