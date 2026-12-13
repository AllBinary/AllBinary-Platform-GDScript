# Generated Code Do Not Modify
# package org.allbinary.emulator.device
class_name TrueTypeFontUtil
extends TrueTypeFontUtilBase

const jinterfaces_TrueTypeFontUtil = " "
const jclassname_TrueTypeFontUtil = "org.allbinary.emulator.device.TrueTypeFontUtil"
var logUtil = null
var preResourceImageUtil = null
var realFontSize = 18
var fontImage = null
static var instance = null
static func jget_instance():
    jclinit_TrueTypeFontUtil()
    return instance
static func jset_instance(value):
    jclinit_TrueTypeFontUtil()
    instance = value
    return value

static var jclinitstate_TrueTypeFontUtil = false
static func jclinit_TrueTypeFontUtil():
    if jclinitstate_TrueTypeFontUtil:
        return
    jclinitstate_TrueTypeFontUtil = true
    instance = TrueTypeFontUtil.new().jinit_TrueTypeFontUtil_0()

func jfields_TrueTypeFontUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.preResourceImageUtil = PreResourceImageUtil.getInstance_0()
    self.fontImage = OpenGLESImage.jget_NULL_OPENGL_IMAGE()
    return self

static func getInstance_0():
    jclinit_TrueTypeFontUtil()
    return TrueTypeFontUtil.instance

func jinit_TrueTypeFontUtil_0():
    jclinit_TrueTypeFontUtil()
    super.jinit_TrueTypeFontUtilBase_1(1)
    self.jfields_TrueTypeFontUtil()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func saveFontAtlasAsFile_0():
    while true:
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = ResourceUtil.getInstance_0().getContext_0().getFilesDir_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var path = (J.jstr(file.getAbsolutePath_0()) + J.jstrs(CanvasStrings.getInstance_0().FONT_ATLAS))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(path, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fos = FileOutputStream.new().jinit_FileOutputStream_1(path)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var bitmap = (self.fontImage.openGLBitmap.getImage_0()).getBitmap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        bitmap.compress_3(Bitmap.CompressFormat.PNG, 100, fos)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        PreLogUtil.putOE_4(commonStrings.EXCEPTION, self, commonStrings.EXCEPTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFontBitmapGL_4(gl, filename, cellSize, basicColor):
    if J.jsame(self.fontImage, OpenGLESImage.jget_NULL_OPENGL_IMAGE()):
        var cellsPerRow2 = (self.CELLS_PER_ROW * 2)
        var cellsPerRow3 = (self.CELLS_PER_ROW * 3)
        var cellsPerRow4 = (self.CELLS_PER_ROW * 4)
        var cellsPerRow5 = (self.CELLS_PER_ROW * 5)
        var cellsPerRow6 = (self.CELLS_PER_ROW * 6)
        var cellsPerRow7 = (self.CELLS_PER_ROW * 7)
        var typeface = Typeface.DEFAULT
        var textureSize = getAsTextureSize_1((self.CELLS_PER_ROW * cellSize))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var bitmap = Bitmap.createBitmap_3(textureSize, textureSize, Bitmap.Config.jget_ARGB_8888())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var canvas = Canvas.new().jinit_Canvas_1(bitmap)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var paint = Paint.new().jinit_Paint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paint.setTypeface_1(typeface)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paint.setTextSize_1(J.jtofloat(self.realFontSize))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paint.setAlpha_1(J.jd2i(basicColor.alpha))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paint.setColor_1(basicColor.intValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var biggestHeight = 0
        var bounds = Rect.new().jinit_Rect_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var x = 0
        var y = 0
        if true:
            var index = 0
            while (index < self.size):
                self.characterArray[0] = J.d_charAt_1(self.pattern, index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                paint.getTextBounds_4(self.characterArray, 0, 1, bounds)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self._characterWidth[index] = bounds.right
                if ((bounds.bottom - bounds.top) > biggestHeight):
                    biggestHeight = (bounds.bottom - bounds.top)
                x = ((J.jfrem(index, self.CELLS_PER_ROW)) * cellSize)
                x = (((int(x + ((cellSize >> (1 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                x = (((int(x - ((self._characterWidth[index] >> (1 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y = 0
                if (index >= self.CELLS_PER_ROW):
                    y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (index >= cellsPerRow2):
                    y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (index >= cellsPerRow3):
                    y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (index >= cellsPerRow4):
                    y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (index >= cellsPerRow5):
                    y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (index >= cellsPerRow6):
                    y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (index >= cellsPerRow7):
                    y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y = (((int(y - ((cellSize >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                canvas.drawText_6(self.characterArray, 0, 1, J.jtofloat(J.jtofloat(x) - 3.0), J.jtofloat(J.jtofloat(y) - 6.0), paint)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvas.save_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var image = AndroidImmutableImage.create_1(bitmap)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.fontImage = self.preResourceImageUtil.encapsulate_1(image)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return self.fontImage
    else:
        return self.fontImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getFontWidths_2(filename, fontSize):
    var typeface = Typeface.DEFAULT
    var paint = Paint.new().jinit_Paint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paint.setTypeface_1(typeface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paint.setTextSize_1(J.jtofloat(fontSize))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paint.setARGB_4(255, 255, 255, 255)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bounds = Rect.new().jinit_Rect_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < self.size):
            self.characterArray[0] = J.d_charAt_1(self.pattern, index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            paint.getTextBounds_4(self.characterArray, 0, 1, bounds)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < self.lastCapIndex):
                if (self.characterArray[0] == 49):
                    self._characterWidth[index] = (bounds.right + 3)
                elif (((((((self.characterArray[0] == 74) or (self.characterArray[0] == 86)) or (self.characterArray[0] == 50)) or (self.characterArray[0] == 57)) or (self.characterArray[0] == 73)) or (self.characterArray[0] == 78)) or (self.characterArray[0] == 85)):
                    self._characterWidth[index] = (bounds.right + 1)
                elif ((((self.characterArray[0] == 52) or (self.characterArray[0] == 67)) or (self.characterArray[0] == 69)) or (self.characterArray[0] == 79)):
                    self._characterWidth[index] = (bounds.right - 2)
                elif ((((((self.characterArray[0] == 66) or (self.characterArray[0] == 68)) or (self.characterArray[0] == 71)) or (self.characterArray[0] == 72)) or (self.characterArray[0] == 84)) or (self.characterArray[0] == 87)):
                    self._characterWidth[index] = (bounds.right - 3)
                elif (((self.characterArray[0] == 65) or (self.characterArray[0] == 81)) or (self.characterArray[0] == 82)):
                    self._characterWidth[index] = (bounds.right - 5)
                elif (self.characterArray[0] == 77):
                    self._characterWidth[index] = (bounds.right - 6)
                elif (self.characterArray[0] == 109):
                    self._characterWidth[index] = (bounds.right - 8)
                else:
                    self._characterWidth[index] = bounds.right
            else:
                if (self.characterArray[0] == 32):
                    self._characterWidth[index] = (bounds.right + 10)
                elif ((((((self.characterArray[0] == 108) or (self.characterArray[0] == 105)) or (self.characterArray[0] == 106)) or (self.characterArray[0] == 46)) or (self.characterArray[0] == 33)) or (self.characterArray[0] == 124)):
                    self._characterWidth[index] = (bounds.right + 6)
                elif ((((self.characterArray[0] == 102) or (self.characterArray[0] == 116)) or (self.characterArray[0] == 117)) or (self.characterArray[0] == 118)):
                    self._characterWidth[index] = (bounds.right + 1)
                elif (self.characterArray[0] == 114):
                    self._characterWidth[index] = (bounds.right + 2)
                elif ((((self.characterArray[0] == 97) or (self.characterArray[0] == 98)) or (self.characterArray[0] == 103)) or (self.characterArray[0] == 117)):
                    self._characterWidth[index] = (bounds.right - 1)
                elif ((self.characterArray[0] == 111) or (self.characterArray[0] == 101)):
                    self._characterWidth[index] = (bounds.right - 2)
                elif (self.characterArray[0] == 109):
                    self._characterWidth[index] = (bounds.right - 7)
                else:
                    self._characterWidth[index] = bounds.right
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self._characterWidth[0] = (((int(((fontSize >> (1 & 31))) - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    return self._characterWidth

