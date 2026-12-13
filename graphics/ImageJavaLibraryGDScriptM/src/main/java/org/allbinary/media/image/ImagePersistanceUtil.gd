# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImagePersistanceUtil
extends JObject

const jinterfaces_ImagePersistanceUtil = " "
const jclassname_ImagePersistanceUtil = "org.allbinary.media.image.ImagePersistanceUtil"
var logUtil = null
var commonStrings = null
static var instance = null
static func jget_instance():
    jclinit_ImagePersistanceUtil()
    return instance
static func jset_instance(value):
    jclinit_ImagePersistanceUtil()
    instance = value
    return value

static var jclinitstate_ImagePersistanceUtil = false
static func jclinit_ImagePersistanceUtil():
    if jclinitstate_ImagePersistanceUtil:
        return
    jclinitstate_ImagePersistanceUtil = true
    instance = ImagePersistanceUtil.new().jinit_ImagePersistanceUtil_0()

func jfields_ImagePersistanceUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ImagePersistanceUtil_0():
    jclinit_ImagePersistanceUtil()
    super.jinit_JObject_0()
    self.jfields_ImagePersistanceUtil()
    return self

static func getInstance_0():
    jclinit_ImagePersistanceUtil()
    return ImagePersistanceUtil.instance

func saveWithBatik_2(file, bufferedImage):
    var batikPNGImageWriter = PNGImageWriter.new().jinit_PNGImageWriter_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fileOutputStream = AbFileOutputStream.createFromAbFile_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        batikPNGImageWriter.writeImage_2(bufferedImage, fileOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        fileOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        StreamUtil.getInstance_0().close_1(fileOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Wrote Image: ") + J.jstrs(file.getAbsolutePath_0())), self, self.commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return

func saveWithImageIO_2_String_BufferedImage(filePath, bufferedImage):
    saveWithImageIO_2_File_BufferedImage(File.new().jinit_File_1(filePath), bufferedImage)
    if JThrowable.any_pending and JThrowable.pending != null: return

func saveWithImageIO_2_File_BufferedImage(file, bufferedImage):
    var writer = null
    var ios = null
    while true:
        var iter = ImageIO.getImageWritersByFormatName_1("jpeg")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not iter.hasNext_0()):
            self.logUtil.putF_3("Unable to save image to jpeg file type.", self, self.commonStrings.SAVE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return
        if JThrowable.any_pending and JThrowable.pending != null: break
        writer = iter.next_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ios = ImageIO.createImageOutputStream_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        writer.setOutput_1(ios)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var iwp = writer.getDefaultWriteParam_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        iwp.setCompressionMode_1(ImageWriteParam.MODE_EXPLICIT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        iwp.setCompressionQuality_1(0.95)
        if JThrowable.any_pending and JThrowable.pending != null: break
        writer.write_3(null, IIOImage.new().jinit_IIOImage_3(bufferedImage, null, null), iwp)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs("Wrote Image: ") + J.jstrs(file.getAbsolutePath_0())), self, self.commonStrings.SAVE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        while true:
            if (ios != null):
                ios.flush_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                while true:
                    if (ios != null):
                        self.logUtil.putF_3(J.d_toString_0(ios), ios, self.commonStrings.CLOSE)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        ios.close_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    break
                if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                    var e = JThrowable.take()
                    self.logUtil.put_4(self.commonStrings.EXCEPTION, ios, self.commonStrings.CLOSE, e)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (writer != null):
                writer.dispose_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
            var e2 = JThrowable.take()
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e2)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

