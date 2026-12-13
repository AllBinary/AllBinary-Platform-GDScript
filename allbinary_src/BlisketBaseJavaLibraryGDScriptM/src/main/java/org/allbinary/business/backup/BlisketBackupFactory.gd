# Generated Code Do Not Modify
# package org.allbinary.business.backup
class_name BlisketBackupFactory
extends JObject

const jinterfaces_BlisketBackupFactory = " "
const jclassname_BlisketBackupFactory = "org.allbinary.business.backup.BlisketBackupFactory"
var logUtil = null
var stringUtil = null
var commonStrings = null
var directory = null
static var instance = null
static func jget_instance():
    jclinit_BlisketBackupFactory()
    return instance
static func jset_instance(value):
    jclinit_BlisketBackupFactory()
    instance = value
    return value

static var jclinitstate_BlisketBackupFactory = false
static func jclinit_BlisketBackupFactory():
    if jclinitstate_BlisketBackupFactory:
        return
    jclinitstate_BlisketBackupFactory = true
    instance = BlisketBackupFactory.new().jinit_BlisketBackupFactory_0()

func jfields_BlisketBackupFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.directory = Directory.getInstance_0()
    return self

func jinit_BlisketBackupFactory_0():
    jclinit_BlisketBackupFactory()
    super.jinit_JObject_0()
    self.jfields_BlisketBackupFactory()
    return self

static func getInstance_0():
    jclinit_BlisketBackupFactory()
    return BlisketBackupFactory.instance

func getFileBasicArrayList_1(pathString):
    var path = AbPath.new().jinit_AbPath_2(pathString, self.stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var file = AbFile.createAbFileFromAbPath_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.directory.search_2(file, true)

func backup_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "backup()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(PATH_GLOBALS.getInstance_0().BACKUP_PATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupPath = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var path = AbPath.new().jinit_AbPath_2(backupPath, self.stringUtil.EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileBasicArrayList = getFileBasicArrayList_1(backupPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        backup_2(fileBasicArrayList, (J.jstrs(path.toFileSystemString_0()) + J.jstrs("backup.zip")))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backup()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func backupViews_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "backupViews()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(PATH_GLOBALS.getInstance_0().BACKUP_PATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupPath = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var path = AbPath.new().jinit_AbPath_2(backupPath, self.stringUtil.EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontsEntity = StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = storeFrontNamesBasicArrayList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nextStore = null
        var viewsPath = null
        if true:
            var index = 0
            while (index < size):
                nextStore = storeFrontNamesBasicArrayList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(PATH_GLOBALS.getInstance_0().VIEWS_PATH)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(nextStore)
                if JThrowable.any_pending and JThrowable.pending != null: break
                viewsPath = J.d_toString_0(stringBuffer)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Backup Store Views: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(nextStore)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" from: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(viewsPath)
                if JThrowable.any_pending and JThrowable.pending != null: break
                PreLogUtil.put_3(J.d_toString_0(stringBuffer), self, "backupViews()")
                if JThrowable.any_pending and JThrowable.pending != null: break
                fileBasicArrayList.addAllList_1(getFileBasicArrayList_1(viewsPath))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        backup_2(fileBasicArrayList, (J.jstrs(path.toFileSystemString_0()) + J.jstrs("backupViews.zip")))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backupViews()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func backupResources_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "backupResources()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(PATH_GLOBALS.getInstance_0().BACKUP_PATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupPath = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var path = AbPath.new().jinit_AbPath_2(backupPath, self.stringUtil.EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontsEntity = StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = storeFrontNamesBasicArrayList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nextStore = null
        var storeFrontInterface = null
        var resourcesPath = null
        if true:
            var index = 0
            while (index < size):
                nextStore = storeFrontNamesBasicArrayList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                storeFrontInterface = storeFrontsEntity.getStoreFrontInterface_1(nextStore)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(storeFrontInterface.getCurrentHostNamePath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(storeFrontInterface.getCategoryPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                resourcesPath = J.d_toString_0(stringBuffer)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Backup Store Resrouces: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(nextStore)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" from: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(resourcesPath)
                if JThrowable.any_pending and JThrowable.pending != null: break
                PreLogUtil.put_3(J.d_toString_0(stringBuffer), self, "backupResources()")
                if JThrowable.any_pending and JThrowable.pending != null: break
                fileBasicArrayList.addAllList_1(getFileBasicArrayList_1(resourcesPath))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        backup_2(fileBasicArrayList, (J.jstrs(path.toFileSystemString_0()) + J.jstrs("backupResources.zip")))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backupResources()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func backupJsps_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "backupJsps()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(PATH_GLOBALS.getInstance_0().BACKUP_PATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupPath = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var path = AbPath.new().jinit_AbPath_2(backupPath, self.stringUtil.EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontsEntity = StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = storeFrontNamesBasicArrayList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nextStore = null
        if true:
            var index = 0
            while (index < size):
                nextStore = storeFrontNamesBasicArrayList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                PreLogUtil.put_3((J.jstrs("Backup Store Jsps: ") + J.jstrs(nextStore)), self, "backupJsps()")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(nextStore)
                if JThrowable.any_pending and JThrowable.pending != null: break
                fileBasicArrayList.addAllList_1(getFileBasicArrayList_1(J.d_toString_0(stringBuffer)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        backup_2(fileBasicArrayList, (J.jstrs(path.toFileSystemString_0()) + J.jstrs("backupJsps.zip")))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backupJsps()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func backup_2(fileBasicArrayList, zipFile):
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("ZipFile: ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(zipFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(" BasicArrayList: ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.appendint_1(fileBasicArrayList.size_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        PreLogUtil.put_3((J.jstrs("Creating Backup Zip File: ") + J.jstrs(J.d_toString_0(stringBuffer))), self, "backup()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        ZipFileUtil.getInstance_0().create_2(zipFile, fileBasicArrayList)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3("Created Backup Zip File", self, "backup()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backup()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

