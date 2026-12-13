# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
class_name GenericProfileActions
extends JObject

const jinterfaces_GenericProfileActions = " DomNodeInterface DomDocumentMappingInterface "
const jclassname_GenericProfileActions = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions"
var logUtil = null
var commonFileStrings = null
var name = null
var genericProfileActionsJPanel = null
var actionsDefaultListModelHelper = null
var hashMap = null
static var DEFAULT_PROFILE_ACTIONS_PATH = null
static func jget_DEFAULT_PROFILE_ACTIONS_PATH():
    jclinit_GenericProfileActions()
    return DEFAULT_PROFILE_ACTIONS_PATH
static func jset_DEFAULT_PROFILE_ACTIONS_PATH(value):
    jclinit_GenericProfileActions()
    DEFAULT_PROFILE_ACTIONS_PATH = value
    return value

static var jclinitstate_GenericProfileActions = false
static func jclinit_GenericProfileActions():
    if jclinitstate_GenericProfileActions:
        return
    jclinitstate_GenericProfileActions = true
    DEFAULT_PROFILE_ACTIONS_PATH = (J.jstr(GenericProfiles.DEFAULT_PROFILES_PATH) + J.jstrs("actions/"))

func jfields_GenericProfileActions():
    self.logUtil = LogUtil.getInstance_0()
    self.commonFileStrings = CommonDataFileStrings.getInstance_0()
    return self

func jinit_GenericProfileActions_2(genericProfileActionsJPanel, name):
    jclinit_GenericProfileActions()
    super.jinit_JObject_0()
    self.jfields_GenericProfileActions()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_1(genericProfileActionsJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    load_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GenericProfileActions_3_GenericProfileActionsJPanel_AbPath_String(genericProfileActionsJPanel, abPath, name):
    jclinit_GenericProfileActions()
    super.jinit_JObject_0()
    self.jfields_GenericProfileActions()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_1(genericProfileActionsJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    load_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GenericProfileActions_3_GenericProfileActionsJPanel_FileInputStream_String(genericProfileActionsJPanel, fileInputStream, name):
    jclinit_GenericProfileActions()
    super.jinit_JObject_0()
    self.jfields_GenericProfileActions()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_1(genericProfileActionsJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    fileInit_1(fileInputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(genericProfileActionsJPanel):
    setGenericProfileActionsJPanel_1(genericProfileActionsJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.actionsDefaultListModelHelper = DefaultListModelHelper.new().jinit_DefaultListModelHelper_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setHashMap_1(HashMap.new().jinit_HashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func save_0():
    var idFile = FileOutputStream.new().jinit_FileOutputStream_1((J.jstrs((J.jstr(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) + J.jstrs(getName_0()))) + J.jstrs(self.commonFileStrings._XML)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var idOutData = DataOutputStream.new().jinit_DataOutputStream_1(idFile)
    if JThrowable.any_pending and JThrowable.pending != null: return
    idOutData.writeBytes_1(XmlDocumentHelper.toString_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFile_1(name):
    var fileName = (J.jstrs((J.jstrs(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) + J.jstrs(name))) + J.jstrs(self.commonFileStrings._XML))
    return File.new().jinit_File_1(fileName)

func load_0():
    var file = getFile_1(getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if file.isFile_0():
        var idFile = FileInputStream.new().jinit_FileInputStream_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: return
        fileInit_1(idFile)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3((J.jstrs("No Profile: ") + J.jstr(file.getAbsolutePath_0())), self, "Contructor")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func fileInit_1(fileInputStream):
    var bytes = J.jnewarray(100000, 0)
    var length = fileInputStream.read_1(bytes)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var data = J.jnewstring(bytes)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var endIndex = J.s_lastIndexOf_1(data, 62)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var document = DomDocumentHelper.create_1(J.s_substring_2(data, 0, (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var nameNodeList = document.getElementsByTagName_1(GenericProfileActionsData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Number Of Profiles Specified: ") + J.jstr(nameNodeList.getLength_0())), self, "Contructor")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < nameNodeList.getLength_0()):
            var node = nameNodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var nodeList = node.getChildNodes_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (nodeList != null):
                initActions_1(nodeList)
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstr(GenericProfileActionData.NAME) + J.jstrs(" Name Node Node Children"))))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs((J.jstrs("Loaded: ") + J.jstr(getHashMap_0().size_0()))) + J.jstrs(" Configuration Profile Action(s)")), self, "Contructor")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().initDefaultModelList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initActions_1(nodeList):
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var actionNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (actionNode != null):
                var genericConfigurationProfileAction = GenericProfileAction.new().jinit_GenericProfileAction_2(getGenericProfileActionsJPanel_0().getGenericProfileActionJPanel_0(), actionNode)
                if JThrowable.any_pending and JThrowable.pending != null: return
                getHashMap_0().put_2(genericConfigurationProfileAction.getName_0(), genericConfigurationProfileAction)
                if JThrowable.any_pending and JThrowable.pending != null: return
                getDefaultListModelHelper_0().add_1(genericConfigurationProfileAction.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstr(GenericProfileActionData.NAME) + J.jstrs(" Node Null"))))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDefaultListModelHelper_0():
    return self.actionsDefaultListModelHelper

func getAction_1(string):
    return getHashMap_0().get_1(string)

func add_1(name):
    var genericProfileAction = GenericProfileAction.new().jinit_GenericProfileAction_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getHashMap_0().put_2(genericProfileAction.getName_0(), genericProfileAction)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().add_1(genericProfileAction.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().initDefaultModelList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    save_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(name):
    getHashMap_0().remove_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().remove_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().initDefaultModelList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    save_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionsData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var set = getHashMap_0().keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var actionNameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(actionNameArray)
    if true:
        var index = 0
        while (index < size):
            var nextActionName = actionNameArray[index]
            var nextGenericProfileAction = getAction_1(nextActionName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(nextGenericProfileAction.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func toXmlDoc_0():
    var document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    document.appendChild_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

func getGenericProfileActionsJPanel_0():
    return self.genericProfileActionsJPanel

func setGenericProfileActionsJPanel_1(genericProfileActionsJPanel):
    self.genericProfileActionsJPanel = genericProfileActionsJPanel

func getHashMap_0():
    return self.hashMap

func setHashMap_1(hashMap):
    self.hashMap = hashMap

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

