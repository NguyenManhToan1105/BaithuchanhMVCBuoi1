using System.Data.Entity;
using ShopMVC.Models;

namespace ShopMVC
{
    public class ShopMVCContext : DbContext
    {
        public ShopMVCContext() : base("name=ShopMVCContext")
        {
            // Tắt kiểm tra database thay đổi
            Database.SetInitializer<ShopMVCContext>(null);
        }

        public DbSet<SanPham> SanPhams { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);
            modelBuilder.Entity<SanPham>().ToTable("SanPham");
        }
    }
}