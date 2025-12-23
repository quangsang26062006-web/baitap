using System;
using System.Collections.Generic;

namespace  api.Models.QLKHCanBo;

public partial class tbCanBoDeTaiKH
{
    public int IdCanBoDeTaiKH { get; set; }

    public int? IdDeTaiKHCanBo { get; set; }

    public int? IdCanBo { get; set; }

    public string? VaiTro { get; set; }

    public string? GhiChu { get; set; }
}
