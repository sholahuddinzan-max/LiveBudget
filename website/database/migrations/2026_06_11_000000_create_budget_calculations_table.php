<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('budget_calculations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->onDelete('cascade');
            $table->decimal('gaji_pokok', 15, 2);
            $table->json('tunjangan')->nullable();        // Array {jenis, jumlah}
            $table->string('risiko_kerja')->default('Sedang');
            $table->string('status_perkawinan')->default('Tidak Kawin');
            $table->integer('jumlah_tanggungan')->default(0);
            $table->boolean('gabung_istri')->default(false);
            $table->json('biaya_hidup');                   // Array {jenis, jumlah}
            $table->boolean('is_public')->default(false);
            
            // Hasil perhitungan
            $table->decimal('penghasilan_bruto_per_bulan', 15, 2);
            $table->decimal('penghasilan_neto_per_bulan', 15, 2);
            $table->decimal('penghasilan_neto_per_tahun', 15, 2);
            $table->decimal('ptkp', 15, 2);
            $table->decimal('penghasilan_kena_pajak', 15, 2);
            $table->decimal('pph_terutang_setahun', 15, 2);
            $table->decimal('pph_terutang_sebulan', 15, 2);
            $table->decimal('gaji_bersih_setelah_pajak', 15, 2);
            $table->decimal('total_savings', 15, 2);
            $table->decimal('persentase_tabungan', 5, 2);
            $table->string('savings_category');
            
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('budget_calculations');
    }
};