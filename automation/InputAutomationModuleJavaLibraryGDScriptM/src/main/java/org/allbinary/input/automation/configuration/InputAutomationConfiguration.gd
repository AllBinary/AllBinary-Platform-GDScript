# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
class_name InputAutomationConfiguration
extends JObject

const jinterfaces_InputAutomationConfiguration = " "
const jclassname_InputAutomationConfiguration = "org.allbinary.input.automation.configuration.InputAutomationConfiguration"
var logUtil = null
var installed = false
var inputAutomationModuleConfigurationList = null
static var FILENAME = "InputAutomationConfig.xml"
static func jget_FILENAME():
    return FILENAME
static func jset_FILENAME(value):
    FILENAME = value
    return value

func jfields_InputAutomationConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InputAutomationConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationConfiguration()
    pass
    return self

static func getFile_0():
    return File.new().jinit_File_1(InputAutomationConfiguration.FILENAME)

func isInstalled_0():
    return self.installed

func setInstalled_1(installed):
    self.installed = installed
    self.logUtil.putF_3((J.jstrs("Installed: ") + J.jstr(installed)), self, "setIntalled")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInputAutomationModuleConfigurationList_0():
    return self.inputAutomationModuleConfigurationList

func save_0():
    var document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var file = File.new().jinit_File_1(InputAutomationConfiguration.FILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    FileUtil.getInstance_0().copy_2(AbPath.new().jinit_AbPath_2(file.getAbsolutePath_0(), StringUtil.getInstance_0().EMPTY_STRING), AbPath.new().jinit_AbPath_2((J.jstrs(file.getAbsolutePath_0()) + J.jstrs(".bak.xml")), StringUtil.getInstance_0().EMPTY_STRING))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jaxbContext = JAXBContext.newInstance_1(J.jclassof("InputAutomationConfiguration"))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var marshaller = jaxbContext.createMarshaller_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    marshaller.setProperty_2(Marshaller.JAXB_FORMATTED_OUTPUT, true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    marshaller.marshal_2(self, document)
    if JThrowable.any_pending and JThrowable.pending != null: return
    DomDocumentFileHelper.save_2(FileWrapperUtil.wrapFile_1(file), document)
    if JThrowable.any_pending and JThrowable.pending != null: return

