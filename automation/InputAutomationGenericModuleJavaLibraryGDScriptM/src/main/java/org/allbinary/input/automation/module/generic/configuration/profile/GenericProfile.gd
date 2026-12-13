# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
class_name GenericProfile
extends JObject

const jinterfaces_GenericProfile = " "
const jclassname_GenericProfile = "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile"
var logUtil = null
var name = null
var vector = null
var genericProfileActions = null

func jfields_GenericProfile():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericProfile_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_GenericProfile()
    setName_1(DomNodeHelper.getTextNodeValue_1(node))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Name: ") + J.jstrs(getName_0()))) + J.jstrs(" Child Nodes: "))) + J.jstr(nodeList.getLength_0())), self, "Contructor")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var profileNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (J.d_compareTo_1(profileNode.getNodeName_0(), GenericProfileDataWorkerData.NAME) == 0):
                var genericProfileDataWorkerType = GenericProfileDataWorkerType.getInstance_1(profileNode)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                self.logUtil.putF_3((J.jstrs("Adding GenericProfileDataWorkerType: ") + J.jstrs(J.d_toString_0(genericProfileDataWorkerType))), self, "Contructor")
                if JThrowable.any_pending and JThrowable.pending != null: return self
                self.vector.add_1(genericProfileDataWorkerType)
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GenericProfile_1_String(name):
    super.jinit_JObject_0()
    self.jfields_GenericProfile()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getGenericProfileDataWorkerTypeVector_0():
    return self.vector

func add_1(genericProfileDataWorkerType):
    if (not self.vector.contains_1(genericProfileDataWorkerType)):
        self.vector.add_1(genericProfileDataWorkerType)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(genericProfileDataWorkerType):
    self.vector.remove_1(genericProfileDataWorkerType)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    var node = ModDomHelper.createTextNode_3(document, GenericProfileData.NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var genericProfileDataWorkerType = self.vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(genericProfileDataWorkerType.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

func getGenericProfileActions_0():
    return self.genericProfileActions

func setGenericProfileActions_1(genericProfileActions):
    self.genericProfileActions = genericProfileActions

