<?php

namespace App\Support;

use Illuminate\Http\Request;
use Illuminate\Http\UploadedFile;
use Illuminate\Validation\ValidationException;

class ImageDataUri
{
    private const ALLOWED_MIMES = [
        'image/jpeg',
        'image/jpg',
        'image/png',
        'image/webp',
    ];

    // Batas ~650 KB biner (base64 ~900 KB) agar cepat disimpan & ditampilkan di Postgres/mobile
    private const MAX_DATA_URI_LENGTH = 900_000;

    public static function fromUploadedFile(UploadedFile $file): string
    {
        $mime = strtolower((string) $file->getMimeType());
        if (! in_array($mime, self::ALLOWED_MIMES, true)) {
            throw ValidationException::withMessages([
                'image' => ['Format gambar harus JPG, PNG, atau WEBP.'],
            ]);
        }

        if ($mime === 'image/jpg') {
            $mime = 'image/jpeg';
        }

        $raw = file_get_contents($file->getRealPath());
        if ($raw === false) {
            throw ValidationException::withMessages([
                'image' => ['Gagal membaca file gambar.'],
            ]);
        }

        return 'data:'.$mime.';base64,'.base64_encode($raw);
    }

    public static function fromRequest(Request $request, string $fileField, ?string $dataUriField = null): ?string
    {
        if ($request->hasFile($fileField)) {
            return self::fromUploadedFile($request->file($fileField));
        }

        if ($dataUriField !== null && $request->filled($dataUriField)) {
            $val = trim((string) $request->input($dataUriField));
            if (
                strlen($val) > self::MAX_DATA_URI_LENGTH
                || ! preg_match('/^data:image\/(jpeg|jpg|png|webp);base64,[A-Za-z0-9+\/=]+$/', $val)
            ) {
                throw ValidationException::withMessages([
                    $dataUriField => ['Format atau ukuran bukti gambar tidak valid (maks ~650 KB JPG/PNG/WEBP).'],
                ]);
            }

            return $val;
        }

        return null;
    }
}
