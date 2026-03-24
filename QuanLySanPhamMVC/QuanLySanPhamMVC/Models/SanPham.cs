using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ShopMVC.Models
{
    [Table("SanPham")]
    public class SanPham
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        [Column("MaSanPham")]
        public int MaSanPham { get; set; }

        [Required(ErrorMessage = "Tên sản phẩm không được để trống")]
        [Column("TenSanPham")]
        [StringLength(200, ErrorMessage = "Tên sản phẩm không được vượt quá 200 ký tự")]
        [Display(Name = "Tên sản phẩm")]
        public string TenSanPham { get; set; }

        [Required(ErrorMessage = "Giá không được để trống")]
        [Column("Gia")]
        [Display(Name = "Giá bán")]
        [DataType(DataType.Currency)]
        public decimal Gia { get; set; }

        [Column("GiaGoc")]
        [Display(Name = "Giá gốc")]
        [DataType(DataType.Currency)]
        public decimal? GiaGoc { get; set; }

        [Column("PhanTramGiam")]
        [Display(Name = "Phần trăm giảm giá")]
        public decimal? PhanTramGiam { get; set; }

        [Column("HinhAnh")]
        [Display(Name = "Hình ảnh")]
        [StringLength(500)]
        public string HinhAnh { get; set; }

        [Column("MoTa")]
        [Display(Name = "Mô tả")]
        [StringLength(500)]
        public string MoTa { get; set; }
    }
}