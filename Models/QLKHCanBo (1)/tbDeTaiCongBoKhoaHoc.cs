using System;
using System.Collections.Generic;

namespace  api.Models.QLKHCanBo;

public partial class tbDeTaiCongBoKhoaHoc
{
    public int IdDeTaiCongBoKhoaHoc { get; set; }

    public int? IdDeTai { get; set; }

    public int? IdCongBoKhoaHoc { get; set; }

    public string? GhiChu { get; set; }

    public string? TenTaiLieu { get; set; }

    public string? SoTaiLieu { get; set; }
}
