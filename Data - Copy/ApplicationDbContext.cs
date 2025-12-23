using Microsoft.EntityFrameworkCore;
using baitap2.Models;

namespace baitap2.Data;

public class ApplicationDbContext : DbContext
{
    public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options)
        : base(options)
    {
    }

    public DbSet<DanhMuc> DanhMucs { get; set; }
    public DbSet<CanBo> CanBos { get; set; }
    public DbSet<DeTai> DeTais { get; set; }
    public DbSet<ThanhVienDeTai> ThanhVienDeTais { get; set; }
    public DbSet<KeHoachNhiemVu> KeHoachNhiemVus { get; set; }
    public DbSet<GiaHanTienDo> GiaHanTienDos { get; set; }
    public DbSet<HoiDongDanhGia> HoiDongDanhGias { get; set; }
    public DbSet<ThanhVienHoiDong> ThanhVienHoiDongs { get; set; }
    public DbSet<KetQuaDanhGia> KetQuaDanhGias { get; set; }
    public DbSet<User> Users { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        modelBuilder.Entity<DanhMuc>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.HasIndex(e => e.MaDanhMuc).IsUnique();
            entity.Property(e => e.MaDanhMuc).IsRequired().HasMaxLength(50);
            entity.Property(e => e.TenDanhMuc).IsRequired().HasMaxLength(200);
            entity.Property(e => e.LoaiDanhMuc).IsRequired().HasMaxLength(100);
        });

        modelBuilder.Entity<CanBo>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.HasIndex(e => e.MaSoCB).IsUnique();
            entity.Property(e => e.MaSoCB).IsRequired().HasMaxLength(50);
            entity.Property(e => e.HoTen).IsRequired().HasMaxLength(200);
            entity.Property(e => e.GioiTinh).IsRequired().HasMaxLength(10);
            entity.Property(e => e.HeSoLuong).HasPrecision(18, 2);
        });

        modelBuilder.Entity<DeTai>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.HasIndex(e => e.MaSoDT).IsUnique();
            entity.Property(e => e.MaSoDT).IsRequired().HasMaxLength(50);
            entity.Property(e => e.TenDeTai).IsRequired().HasMaxLength(500);
            entity.HasOne(e => e.ChuNhiem)
                .WithMany()
                .HasForeignKey(e => e.ChuNhiemId)
                .OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<ThanhVienDeTai>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.TyLeDongGop).HasPrecision(5, 2);
            entity.HasOne(e => e.DeTai)
                .WithMany(d => d.ThanhVienDeTais)
                .HasForeignKey(e => e.DeTaiId)
                .OnDelete(DeleteBehavior.Cascade);
            entity.HasOne(e => e.CanBo)
                .WithMany()
                .HasForeignKey(e => e.CanBoId)
                .OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<KeHoachNhiemVu>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.NoiDungNhiemVu).IsRequired().HasMaxLength(1000);
            entity.Property(e => e.TrangThai).IsRequired().HasMaxLength(50);
            entity.HasOne(e => e.DeTai)
                .WithMany(d => d.KeHoachNhiemVus)
                .HasForeignKey(e => e.DeTaiId)
                .OnDelete(DeleteBehavior.Cascade);
        });

        modelBuilder.Entity<GiaHanTienDo>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.LyDoGiaHan).IsRequired().HasMaxLength(500);
            entity.HasOne(e => e.KeHoachNhiemVu)
                .WithMany(k => k.GiaHanTienDos)
                .HasForeignKey(e => e.KeHoachNhiemVuId)
                .OnDelete(DeleteBehavior.Cascade);
        });

        modelBuilder.Entity<HoiDongDanhGia>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.TenNhiemVu).IsRequired().HasMaxLength(500);
            entity.HasOne(e => e.DeTai)
                .WithMany(d => d.HoiDongDanhGias)
                .HasForeignKey(e => e.DeTaiId)
                .OnDelete(DeleteBehavior.Cascade);
        });

        modelBuilder.Entity<ThanhVienHoiDong>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.ChucDanhTrongHoiDong).IsRequired().HasMaxLength(100);
            entity.HasOne(e => e.HoiDongDanhGia)
                .WithMany(h => h.ThanhVienHoiDongs)
                .HasForeignKey(e => e.HoiDongDanhGiaId)
                .OnDelete(DeleteBehavior.Cascade);
            entity.HasOne(e => e.CanBo)
                .WithMany()
                .HasForeignKey(e => e.CanBoId)
                .OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<KetQuaDanhGia>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.KetQua).IsRequired().HasMaxLength(50);
            entity.HasOne(e => e.HoiDongDanhGia)
                .WithMany(h => h.KetQuaDanhGias)
                .HasForeignKey(e => e.HoiDongDanhGiaId)
                .OnDelete(DeleteBehavior.Cascade);
            entity.HasOne(e => e.ThanhVienHoiDong)
                .WithMany()
                .HasForeignKey(e => e.ThanhVienHoiDongId)
                .OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.HasIndex(e => e.Username).IsUnique();
            entity.Property(e => e.Username).IsRequired().HasMaxLength(100);
            entity.Property(e => e.Password).IsRequired().HasMaxLength(255);
            entity.Property(e => e.Role).IsRequired().HasMaxLength(50);
        });
    }
}

