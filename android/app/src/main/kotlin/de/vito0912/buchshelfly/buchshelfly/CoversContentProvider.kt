package de.vito0912.yaabsa

import android.content.ContentProvider
import android.content.ContentValues
import android.content.Context
import android.database.Cursor
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.ImageDecoder
import android.net.Uri
import android.os.Build
import android.os.ParcelFileDescriptor
import android.util.Base64
import android.util.Log
import java.io.File
import java.io.FileInputStream
import java.io.FileNotFoundException
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest
import java.util.concurrent.ConcurrentHashMap
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

class CoversContentProvider : ContentProvider() {
    companion object {
        private const val TAG = "CoversContentProvider"
        private const val MAX_ENCODED_BYTES = 16L * 1024L * 1024L
        private const val MAX_SOURCE_DIMENSION = 16384
        private const val MAX_SOURCE_PIXELS = 64L * 1024L * 1024L
        private const val MAX_OUTPUT_DIMENSION = 1024
        private const val JPEG_QUALITY = 90
    }

    private val locks = ConcurrentHashMap<String, Any>()

    override fun onCreate(): Boolean {
        return true
    }

    @Throws(FileNotFoundException::class)
    override fun openFile(uri: Uri, mode: String): ParcelFileDescriptor? {
        if (mode != "r") {
            throw FileNotFoundException("Artwork is read only")
        }

        val providerContext = context ?: throw FileNotFoundException("Artwork provider is unavailable")
        if (uri.pathSegments.size == 2 && uri.pathSegments[0] == "drawable") {
            val name = uri.lastPathSegment ?: throw FileNotFoundException("No icon name")
            return DrawableIconCache.open(providerContext, name)
        }

        if (uri.pathSegments.size == 2 && uri.pathSegments[0] == "local") {
            val file = resolveLocalCoverFile(providerContext, uri.pathSegments[1])
                ?: throw FileNotFoundException("Artwork file not found")
            return openNormalizedCover(providerContext, file)
        }

        val lastSegment = uri.lastPathSegment ?: throw FileNotFoundException("No URI path segment")
        val source = try {
            val decodedBytes = Base64.decode(lastSegment, Base64.URL_SAFE or Base64.NO_PADDING)
            String(decodedBytes, Charsets.UTF_8)
        } catch (_: IllegalArgumentException) {
            throw FileNotFoundException("Invalid encoded URI")
        }

        if (source.isEmpty()) {
            throw FileNotFoundException("Decoded source URI is empty")
        }

        if (source.startsWith("file://")) {
            val path = Uri.parse(source).path ?: throw FileNotFoundException("No artwork path")
            val file = File(path).canonicalFile
            val directory = File(providerContext.cacheDir, "libCachedImageData").canonicalFile
            if (file.parentFile != directory || !file.isFile) {
                throw FileNotFoundException("Artwork file not found")
            }

            return openNormalizedCover(providerContext, file)
        }

        if (source.startsWith("http://") || source.startsWith("https://")) {
            val cacheDir = File(providerContext.cacheDir, "covers")
            if (!cacheDir.exists()) {
                cacheDir.mkdirs()
            }
            val hashedName = md5(source)
            val cacheFile = File(cacheDir, hashedName)

            if (!cacheFile.exists()) {
                val lockKey = "http:$hashedName"
                val lock = locks.computeIfAbsent(lockKey) { Any() }
                try {
                    synchronized(lock) {
                        if (!cacheFile.exists()) {
                            downloadFile(source, cacheFile)
                        }
                    }
                } finally {
                    locks.remove(lockKey, lock)
                }
            }

            if (cacheFile.exists()) {
                return openNormalizedCover(providerContext, cacheFile)
            } else {
                throw FileNotFoundException("Failed to download artwork")
            }
        }

        throw FileNotFoundException("Unsupported artwork source")
    }

    private fun resolveLocalCoverFile(providerContext: Context, name: String): File? {
        if (!name.matches(Regex("[a-f0-9]{64}"))) {
            return null
        }

        val directory = File(providerContext.cacheDir, "shared_covers").canonicalFile
        val file = File(directory, name).canonicalFile
        if (file.parentFile != directory || !file.isFile) {
            return null
        }

        return file
    }

    @Throws(FileNotFoundException::class)
    private fun openNormalizedCover(providerContext: Context, sourceFile: File): ParcelFileDescriptor {
        val size = sourceFile.length()
        if (!sourceFile.isFile || size <= 0L || size > MAX_ENCODED_BYTES) {
            throw FileNotFoundException("Artwork file is invalid")
        }

        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(sourceFile.path, bounds)

        val isDirectlySupportedMime = bounds.outMimeType == "image/jpeg" || bounds.outMimeType == "image/png"
        if (isDirectlySupportedMime &&
            bounds.outWidth in 1..MAX_OUTPUT_DIMENSION &&
            bounds.outHeight in 1..MAX_OUTPUT_DIMENSION
        ) {
            return ParcelFileDescriptor.open(sourceFile, ParcelFileDescriptor.MODE_READ_ONLY)
        }

        if (bounds.outWidth > MAX_SOURCE_DIMENSION ||
            bounds.outHeight > MAX_SOURCE_DIMENSION ||
            (bounds.outWidth > 0 && bounds.outHeight > 0 &&
                bounds.outWidth.toLong() * bounds.outHeight.toLong() > MAX_SOURCE_PIXELS)
        ) {
            throw FileNotFoundException("Artwork dimensions exceed limits")
        }

        val normalizedDir = File(providerContext.cacheDir, "normalized_covers")
        if (!normalizedDir.isDirectory && !normalizedDir.mkdirs()) {
            throw FileNotFoundException("Normalized artwork cache is unavailable")
        }

        val cacheKey = sha256("v1:${sourceFile.canonicalPath}:${sourceFile.lastModified()}:$size")
        val normalizedFile = File(normalizedDir, cacheKey)

        if (!normalizedFile.isFile || normalizedFile.length() <= 0L) {
            val lockKey = "norm:$cacheKey"
            val lock = locks.computeIfAbsent(lockKey) { Any() }
            try {
                synchronized(lock) {
                    if (!normalizedFile.isFile || normalizedFile.length() <= 0L) {
                        if (!writeNormalizedArtwork(sourceFile, normalizedFile)) {
                            throw FileNotFoundException("Failed to normalize artwork")
                        }
                    }
                }
            } finally {
                locks.remove(lockKey, lock)
            }
        }

        return ParcelFileDescriptor.open(normalizedFile, ParcelFileDescriptor.MODE_READ_ONLY)
    }

    private fun writeNormalizedArtwork(sourceFile: File, destinationFile: File): Boolean {
        val bitmap = decodeScaledBitmap(sourceFile) ?: return false
        val tempFile = File(destinationFile.parentFile, "${destinationFile.name}.tmp")
        try {
            val format = if (bitmap.hasAlpha()) Bitmap.CompressFormat.PNG else Bitmap.CompressFormat.JPEG
            val quality = if (format == Bitmap.CompressFormat.PNG) 100 else JPEG_QUALITY

            FileOutputStream(tempFile).use { output ->
                if (!bitmap.compress(format, quality, output)) {
                    return false
                }
                output.flush()
            }

            if (tempFile.renameTo(destinationFile)) {
                return true
            }

            tempFile.delete()
            return destinationFile.isFile && destinationFile.length() > 0L
        } catch (e: Exception) {
            Log.w(TAG, "Failed to encode normalized artwork", e)
            tempFile.delete()
            return false
        } finally {
            bitmap.recycle()
        }
    }

    private fun decodeScaledBitmap(sourceFile: File): Bitmap? {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            try {
                val source = ImageDecoder.createSource(sourceFile)
                return ImageDecoder.decodeBitmap(source) { decoder, info, _ ->
                    val width = info.size.width
                    val height = info.size.height
                    if (width <= 0 ||
                        height <= 0 ||
                        width > MAX_SOURCE_DIMENSION ||
                        height > MAX_SOURCE_DIMENSION ||
                        width.toLong() * height.toLong() > MAX_SOURCE_PIXELS
                    ) {
                        throw IllegalArgumentException("Artwork dimensions exceed limits")
                    }

                    val longestSide = max(width, height)
                    val scale = min(1.0, MAX_OUTPUT_DIMENSION.toDouble() / longestSide.toDouble())
                    val targetWidth = max(1, (width * scale).roundToInt())
                    val targetHeight = max(1, (height * scale).roundToInt())

                    decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
                    decoder.setTargetSize(targetWidth, targetHeight)
                }
            } catch (e: Exception) {
                Log.w(TAG, "ImageDecoder failed, falling back to BitmapFactory", e)
            }
        }

        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(sourceFile.path, bounds)
        val width = bounds.outWidth
        val height = bounds.outHeight
        if (width <= 0 ||
            height <= 0 ||
            width > MAX_SOURCE_DIMENSION ||
            height > MAX_SOURCE_DIMENSION ||
            width.toLong() * height.toLong() > MAX_SOURCE_PIXELS
        ) {
            return null
        }

        val decodeOptions = BitmapFactory.Options().apply {
            inSampleSize = calculateInSampleSize(width, height, MAX_OUTPUT_DIMENSION)
        }
        val decoded = BitmapFactory.decodeFile(sourceFile.path, decodeOptions) ?: return null
        val longestSide = max(decoded.width, decoded.height)
        if (longestSide <= MAX_OUTPUT_DIMENSION) {
            return decoded
        }

        val scale = MAX_OUTPUT_DIMENSION.toDouble() / longestSide.toDouble()
        val targetWidth = max(1, (decoded.width * scale).roundToInt())
        val targetHeight = max(1, (decoded.height * scale).roundToInt())
        val scaled = Bitmap.createScaledBitmap(decoded, targetWidth, targetHeight, true)
        if (scaled != decoded) {
            decoded.recycle()
        }
        return scaled
    }

    private fun calculateInSampleSize(width: Int, height: Int, maxDimension: Int): Int {
        var inSampleSize = 1
        while ((height / inSampleSize) > maxDimension * 2 || (width / inSampleSize) > maxDimension * 2) {
            inSampleSize *= 2
        }
        return inSampleSize
    }

    private fun downloadFile(urlStr: String, destFile: File): Boolean {
        var connection: HttpURLConnection? = null
        val tempFile = File(destFile.parentFile, destFile.name + ".tmp")
        try {
            val url = URL(urlStr)
            connection = url.openConnection() as HttpURLConnection
            connection.connectTimeout = 5000
            connection.readTimeout = 5000
            connection.instanceFollowRedirects = true
            connection.connect()

            if (connection.responseCode !in 200..299) {
                Log.w(TAG, "Artwork HTTP error code: ${connection.responseCode}")
                return false
            }

            var totalBytes = 0L
            connection.inputStream.use { input ->
                FileOutputStream(tempFile).use { output ->
                    val buffer = ByteArray(16384)
                    while (true) {
                        val read = input.read(buffer)
                        if (read < 0) {
                            break
                        }
                        totalBytes += read
                        if (totalBytes > MAX_ENCODED_BYTES) {
                            tempFile.delete()
                            return false
                        }
                        output.write(buffer, 0, read)
                    }
                    output.flush()
                }
            }

            if (tempFile.exists()) {
                if (tempFile.renameTo(destFile)) {
                    return true
                } else {
                    tempFile.delete()
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error downloading artwork")
            if (tempFile.exists()) {
                tempFile.delete()
            }
        } finally {
            connection?.disconnect()
        }
        return false
    }

    private fun detectMimeType(file: File): String {
        return try {
            val header = ByteArray(12)
            val bytesRead = FileInputStream(file).use { it.read(header) }
            when {
                bytesRead >= 8 &&
                    header[0] == 0x89.toByte() &&
                    header[1] == 0x50.toByte() &&
                    header[2] == 0x4E.toByte() &&
                    header[3] == 0x47.toByte() -> "image/png"
                bytesRead >= 3 &&
                    header[0] == 0xFF.toByte() &&
                    header[1] == 0xD8.toByte() &&
                    header[2] == 0xFF.toByte() -> "image/jpeg"
                else -> "image/png"
            }
        } catch (_: Exception) {
            "image/jpeg"
        }
    }

    private fun md5(str: String): String {
        val md = MessageDigest.getInstance("MD5")
        val bytes = md.digest(str.toByteArray(Charsets.UTF_8))
        return bytes.joinToString("") { "%02x".format(it) }
    }

    private fun sha256(str: String): String {
        val md = MessageDigest.getInstance("SHA-256")
        val bytes = md.digest(str.toByteArray(Charsets.UTF_8))
        return bytes.joinToString("") { "%02x".format(it) }
    }

    override fun query(
        uri: Uri,
        projection: Array<out String>?,
        selection: String?,
        selectionArgs: Array<out String>?,
        sortOrder: String?
    ): Cursor? = null

    override fun getType(uri: Uri): String {
        if (uri.pathSegments.firstOrNull() == "drawable") {
            return "image/png"
        }
        if (uri.pathSegments.size == 2 && uri.pathSegments[0] == "local") {
            val providerContext = context ?: return "image/jpeg"
            val file = resolveLocalCoverFile(providerContext, uri.pathSegments[1]) ?: return "image/jpeg"
            return detectMimeType(file)
        }

        val source = try {
            val lastSegment = uri.lastPathSegment ?: return "image/jpeg"
            val decodedBytes = Base64.decode(lastSegment, Base64.URL_SAFE or Base64.NO_PADDING)
            String(decodedBytes, Charsets.UTF_8)
        } catch (_: Exception) {
            ""
        }
        return when {
            source.endsWith(".png", ignoreCase = true) -> "image/png"
            else -> "image/jpeg"
        }
    }

    override fun insert(uri: Uri, values: ContentValues?): Uri? = null

    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int = 0

    override fun update(
        uri: Uri,
        values: ContentValues?,
        selection: String?,
        selectionArgs: Array<out String>?
    ): Int = 0
}
