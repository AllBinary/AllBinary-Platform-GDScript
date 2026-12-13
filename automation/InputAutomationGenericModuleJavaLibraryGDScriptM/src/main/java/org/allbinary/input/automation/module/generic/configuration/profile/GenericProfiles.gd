# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
class_name GenericProfiles
extends JObject

const jinterfaces_GenericProfiles = " DomNodeInterface DomDocumentMappingInterface "
const jclassname_GenericProfiles = "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles"
var logUtil = null
var hashMap = null
var profilesDefaultListModelHelper = null
var fileName = null
static var DEFAULT_PROFILES_PATH = "./modules/configs/profiles/"
static func jget_DEFAULT_PROFILES_PATH():
    jclinit_GenericProfiles()
    return DEFAULT_PROFILES_PATH
static func jset_DEFAULT_PROFILES_PATH(value):
    jclinit_GenericProfiles()
    DEFAULT_PROFILES_PATH = value
    return value
static var DEFAULT_PROFILE_ACTIONS_PATH = null
static func jget_DEFAULT_PROFILE_ACTIONS_PATH():
    jclinit_GenericProfiles()
    return DEFAULT_PROFILE_ACTIONS_PATH
static func jset_DEFAULT_PROFILE_ACTIONS_PATH(value):
    jclinit_GenericProfiles()
    DEFAULT_PROFILE_ACTIONS_PATH = value
    return value
static var DEFAULT_FILE = null
static func jget_DEFAULT_FILE():
    jclinit_GenericProfiles()
    return DEFAULT_FILE
static func jset_DEFAULT_FILE(value):
    jclinit_GenericProfiles()
    DEFAULT_FILE = value
    return value

static var jclinitstate_GenericProfiles = false
static func jclinit_GenericProfiles():
    if jclinitstate_GenericProfiles:
        return
    jclinitstate_GenericProfiles = true
    DEFAULT_PROFILE_ACTIONS_PATH = (J.jstr(GenericProfiles.DEFAULT_PROFILES_PATH) + J.jstrs("actions/"))
    DEFAULT_FILE = (J.jstr(GenericProfiles.DEFAULT_PROFILES_PATH) + J.jstrs("profiles.xml"))

func jfields_GenericProfiles():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericProfiles_1(fileName):
    jclinit_GenericProfiles()
    super.jinit_JObject_0()
    self.jfields_GenericProfiles()
    self.fileName = fileName
    self.profilesDefaultListModelHelper = DefaultListModelHelper.new().jinit_DefaultListModelHelper_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if File.new().jinit_File_1(fileName).isFile_0():
        var bytes = J.jnewarray(100000, 0)
        var idFile = FileInputStream.new().jinit_FileInputStream_1(fileName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var length = idFile.read_1(bytes)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var data = J.jnewstring(bytes)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var endIndex = J.s_lastIndexOf_1(data, 62)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var document = DomDocumentHelper.create_1(J.s_substring_2(data, 0, (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var nodeList = document.getElementsByTagName_1(GenericProfilesData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs("Number Of Profiles Specified: ") + J.jstr(nodeList.getLength_0())), self, "Contructor")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (nodeList != null):
            initProfiles_1(nodeList.item_1(0))
            if JThrowable.any_pending and JThrowable.pending != null: return self
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstr(GenericProfileActionData.NAME) + J.jstrs(" Name Node Node Children"))))
            return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs((J.jstrs("Loaded: ") + J.jstr(self.hashMap.size_0()))) + J.jstrs(" Configuration Profile Actions")), self, "Contructor")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.logUtil.putF_3((J.jstrs("No Generic Profile: ") + J.jstrs(fileName)), self, "Contructor")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getDefaultListModelHelper_0().initDefaultModelList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initProfiles_1(node):
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var profileNameNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (J.d_compareTo_1(profileNameNode.getNodeName_0(), GenericProfileData.NAME) == 0):
                var genericProfile = GenericProfile.new().jinit_GenericProfile_1(profileNameNode)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.hashMap.put_2(genericProfile.getName_0(), genericProfile)
                if JThrowable.any_pending and JThrowable.pending != null: return
                getDefaultListModelHelper_0().add_1(genericProfile.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDefaultListModelHelper_0():
    return self.profilesDefaultListModelHelper

func get_1(name):
    var genericProfile = self.hashMap.get_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (genericProfile == null):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("No Generic Profile Named: ") + J.jstrs(name))) + J.jstrs(" availability was: "))) + J.jstr(self.hashMap)), self, commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return genericProfile

func add_1(name):
    self.hashMap.put_2(name, GenericProfile.new().jinit_GenericProfile_1(name))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().add_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().initDefaultModelList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    save_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(name):
    self.hashMap.remove_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().remove_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getDefaultListModelHelper_0().initDefaultModelList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    save_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfilesData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var set = self.hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(nameArray)
    if true:
        var index = 0
        while (index < size):
            var genericProfile = self.hashMap.get_1(nameArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(genericProfile.toXmlNode_1(document))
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

func save_0():
    var idFile = FileOutputStream.new().jinit_FileOutputStream_1(self.fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var idOutData = DataOutputStream.new().jinit_DataOutputStream_1(idFile)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var documentString = XmlDocumentHelper.toString_1(toXmlDoc_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    idOutData.writeBytes_1(documentString)
    if JThrowable.any_pending and JThrowable.pending != null: return

