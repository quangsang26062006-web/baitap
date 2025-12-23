using System;
using System.Collections.Generic;

namespace  api.Models.QLKHCanBo;

public partial class tbCapNhatDeTaiKHCanBo
{
    public int IdCapNhatDeTaiKHCanBo { get; set; }

    public int IdDeTaiKHCanBo { get; set; }

    public int IdLoaiCapNhat { get; set; }

    public DateOnly? NgayCapNhat { get; set; }

    public int? IdCanBoCapNhat { get; set; }

    public string? VanBanLienQuan { get; set; }

    public string? NoiDungCu { get; set; }

    public string? NoiDungMoi { get; set; }
}
