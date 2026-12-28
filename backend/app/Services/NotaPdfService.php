<?php

namespace App\Services;

/** PDF nota sederhana (lebar 80mm, font Courier) tanpa dependensi tambahan. */
class NotaPdfService
{
    private const COLS = 36;

    public function render(string $teks): string
    {
        $lines = [];
        foreach (explode("\n", str_replace('*', '', $teks)) as $line) {
            $line = mb_convert_encoding($line, 'Windows-1252', 'UTF-8');
            array_push($lines, ...explode("\n", wordwrap($line, self::COLS, "\n", true)));
        }

        $tinggi = count($lines) * 12 + 32;
        $isi = "BT /F1 9 Tf 12 TL 16 " . ($tinggi - 24) . " Td\n";
        foreach ($lines as $line) {
            $isi .= '(' . addcslashes($line, "\\()\r") . ") Tj T*\n";
        }
        $isi .= 'ET';

        $objects = [
            '<< /Type /Catalog /Pages 2 0 R >>',
            '<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
            "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 226 {$tinggi}] /Resources << /Font << /F1 4 0 R >> >> /Contents 5 0 R >>",
            '<< /Type /Font /Subtype /Type1 /BaseFont /Courier /Encoding /WinAnsiEncoding >>',
            '<< /Length ' . strlen($isi) . " >>\nstream\n{$isi}\nendstream",
        ];

        $pdf = "%PDF-1.4\n";
        $offsets = [];
        foreach ($objects as $i => $obj) {
            $offsets[] = strlen($pdf);
            $pdf .= ($i + 1) . " 0 obj\n{$obj}\nendobj\n";
        }
        $xref = strlen($pdf);
        $pdf .= "xref\n0 6\n0000000000 65535 f \n";
        foreach ($offsets as $o) {
            $pdf .= sprintf("%010d 00000 n \n", $o);
        }

        return $pdf . "trailer\n<< /Size 6 /Root 1 0 R >>\nstartxref\n{$xref}\n%%EOF";
    }
}
