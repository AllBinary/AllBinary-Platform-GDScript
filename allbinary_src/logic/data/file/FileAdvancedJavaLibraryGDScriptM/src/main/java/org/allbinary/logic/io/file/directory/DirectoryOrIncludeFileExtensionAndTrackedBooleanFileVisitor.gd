# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
class_name DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
extends IncludeFileExtensionsBooleanFileVisitor

const jinterfaces_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = " "
const jclassname_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor"
var trackedStrings = null
var gitProcessHelper = null
var includesString = null

func jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor():
    self.trackedStrings = TrackedStrings.getInstance_0()
    self.gitProcessHelper = GitProcessHelper.getInstance_0()
    return self

func jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(filterStringBasicArrayList):
    super.jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList)
    self.jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.includesString = null
    return self

func jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2(filterStringBasicArrayList, includesString):
    super.jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList)
    self.jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.includesString = includesString
    return self

func visit_1(file):
    if file.isDirectory_0():
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.includesString == null) or (J.s_indexOf_1(file.getAbsolutePath_0(), self.includesString) >= 0)):
        return super.visit_1(file)
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func visit_2(file, fileNameString):
    var filePath = file.getPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if super.visit_2(file, fileNameString):
        if (not (((J.s_contains_1(filePath, self.trackedStrings.APPLICATION) or J.s_contains_1(filePath, self.trackedStrings.APP)) or J.s_contains_1(filePath, self.trackedStrings.HTML_TEMP)))):
            if (not ((J.s_contains_1(filePath, self.trackedStrings.TARGET_PATH_WINDOWS) or J.s_contains_1(filePath, self.trackedStrings.TARGET_PATH_UNIX)))):
                if self.gitProcessHelper.isTracked_1(file):
                    return true
                else:
                    pass
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                pass
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

static func main_1(args):
    var commonFileStrings = CommonDataFileStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.add_1(commonFileStrings.JAVA)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePath = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java"
    var result = DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(list).visit_1(AbFile.createAbFileFromRawPath_1(filePath))
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.out.println_1((J.jstrs((J.jstrs(filePath) + J.jstrs(" is Tracked: "))) + J.jstr(result)))
    if JThrowable.any_pending and JThrowable.pending != null: return

