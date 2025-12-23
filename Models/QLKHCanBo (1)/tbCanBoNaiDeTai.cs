using System;
using System.Collections.Generic;

namespace  api.Models.QLKHCanBo;

public partial class tbCanBoNgoaiDeTai
{
    public int Id { get; set; }

    public int? IdDeTai { get; set; }

    public int? IdNhaKhoaHoc { get; set; }

    public string? VaiTro { get; set; }

    public string? GhiChu { get; set; }

    public DateTime? DateCreate { get; set; }
}
