# Generated Code Do Not Modify
# package org.allbinary.animation
class_name PolygonRasterizer
extends JObject

const jinterfaces_PolygonRasterizer = " "
const jclassname_PolygonRasterizer = "org.allbinary.animation.PolygonRasterizer"
static var instance = null
static func jget_instance():
    jclinit_PolygonRasterizer()
    return instance
static func jset_instance(value):
    jclinit_PolygonRasterizer()
    instance = value
    return value

static var jclinitstate_PolygonRasterizer = false
static func jclinit_PolygonRasterizer():
    if jclinitstate_PolygonRasterizer:
        return
    jclinitstate_PolygonRasterizer = true
    instance = PolygonRasterizer.new().jinit_PolygonRasterizer_0()

func jfields_PolygonRasterizer():
    return self

func jinit_PolygonRasterizer_0():
    jclinit_PolygonRasterizer()
    super.jinit_JObject_0()
    self.jfields_PolygonRasterizer()
    return self

static func getInstance_0():
    jclinit_PolygonRasterizer()
    return PolygonRasterizer.instance

func getPixelBuffer_6(svgPath, pathX, pathY, pixelBuffer, width, height):
    var pointCount = PathParser.parsePath_4(svgPath, pathX, pathY, J.jlen(pathX))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < J.jlen(pixelBuffer)):
            pixelBuffer[i] = J.jint(0xFFFFFFFF)
            i = J.jint(i + 1)
    PolygonRasterizer.getInstance_0().fillPolygon_7(pathX, pathY, pointCount, pixelBuffer, width, height, J.jint(0xFFFF00FF))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pixelBuffer

func fillPolygon_7(polyX, polyY, numPoints, buffer, width, height, colorRGB):
    if (numPoints < 3):
        return
    var fixedPoint = FixedPoint.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x = J.jnewarray(numPoints, 0)
    var y = J.jnewarray(numPoints, 0)
    var minY = height
    var maxY = 0
    if true:
        var i = 0
        while (i < numPoints):
            x[i] = fixedPoint.toInt_1(polyX[i])
            if JThrowable.any_pending and JThrowable.pending != null: return
            y[i] = fixedPoint.toInt_1(polyY[i])
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (y[i] < minY):
                minY = y[i]
            if (y[i] > maxY):
                maxY = y[i]
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (minY < 0):
        minY = 0
    if (maxY >= height):
        maxY = (((int(height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var scanlineX = J.jnewarray(numPoints, 0)
    if true:
        var scanY = minY
        while (scanY <= maxY):
            var intersectCount = 0
            if true:
                var i = 0
                while (i < numPoints):
                    var next = J.jrem(((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), numPoints)
                    var x1 = x[i]
                    var y1 = y[i]
                    var x2 = x[next]
                    var y2 = y[next]
                    if ((((y1 < scanY) and (y2 >= scanY))) or (((y2 < scanY) and (y1 >= scanY)))):
                        if (y2 != y1):
                            var interX = (((int(x1 + J.jdiv((((int(((((int(scanY - y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * ((((int(x2 - x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((int(y2 - y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            var jtemp2 = intersectCount
                            intersectCount = J.jint(intersectCount + 1)
                            scanlineX[jtemp2] = interX
                    i = J.jint(i + 1)
            if true:
                var i = 0
                while (i < (((int(intersectCount - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    if true:
                        var j = (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        while (j < intersectCount):
                            if (scanlineX[i] > scanlineX[j]):
                                var temp = scanlineX[i]
                                scanlineX[i] = scanlineX[j]
                                scanlineX[j] = temp
                            j = J.jint(j + 1)
                    i = J.jint(i + 1)
            if true:
                var i = 0
                while (i < intersectCount):
                    if ((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= intersectCount):
                        break
                    var startX = scanlineX[i]
                    var endX = scanlineX[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    if (startX < 0):
                        startX = 0
                    if (endX >= width):
                        endX = (((int(width - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var rowOffset = (((int(scanY * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if true:
                        var pixelX = startX
                        while (pixelX <= endX):
                            buffer[(((int(rowOffset + pixelX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = colorRGB
                            pixelX = J.jint(pixelX + 1)
                    i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            scanY = J.jint(scanY + 1)

func main_1(args):
    var width = 100
    var height = 100
    var pathX = J.jnewarray(200, 0)
    var pathY = J.jnewarray(200, 0)
    var pixelBuffer = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    var svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
    PolygonRasterizer.getInstance_0().getPixelBuffer_6(svgPath, pathX, pathY, pixelBuffer, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

