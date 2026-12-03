Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269729;
	b=LeqANej7M6SvQb2rktPmo8d+VmlWOUrx4ykrAR3BqiNvruE+g9jH0jOjSSLeGZ2O+cEc
	 6wzzs68Y/iH1y3F2JuLF2E1/lmdB9Jf/wgfZ24obNzUDToLNclwBlIqlikZxOrA05LYSx
	 1dYZRhXZbHNf8cvQENktfqD5JkxkmZpxM1blicrdYsRVog6xBO+qg3SS5GyuwTHWSnofx
	 PucWXtG5tS28/LUci6+tvPhQOx1ugbItOhu6YoHX0uQfYYQURaLvFwFYREpXf+al1/pl3
	 sN1sgKtEFOEaDczgsms99CC2sGJTOigSyMia+8HJhnX3LhYRniy9pdhhYUjjaACGAjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=noqci4PsWIm8F54+w1NjUmAL/Zyfa7yIb0xfqbmBLcU=;
	b=kmJ+1hJFOxlb3+P/11zASHmIXkTJUprQ5gaTf82uJP7LLFjdB3cGQ0gfSdJjLNVQjpvg
	 96ZA2AeEPVHjb8BW+vpmqbEzaO6/HR/kHkDWs926rmK8l6C1c22PxtqxJuv/jsCn1hn43
	 ghkTm4aZQKUBIas2rDV+y5V1YPbb6H9Y2Wm9LsXPuHtRrORAyTk0onp/BCNKZhNvsyXxb
	 91fflG/l6/zofwDJW7gCRye8QXsnFZ6JCm39B3FHv+Vk0ZLhZQQq7FnhNs1seB+6st9AX
	 neI6mMsscopA3KUBs8zxGoaJZkgH9nm4csvYllu6cn7rUnI7abn1s3GuQanGrHd89Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MoixylVo;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287B1606A330;
	Thu,  3 Dec 2026 03:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287B1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MoixylVo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796269728; x=1827805728;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=noqci4PsWIm8F54+w1NjUmAL/Zyfa7yIb0xfqbmBLcU=;
  b=MoixylVozGpHs6K0ieP60lQIgVQajVaZWdSCifS4LvJ1JGMviRauofsF
   VzN4VaeAB62Di5foF66j3HKMgvCa8WG4k1VQxTXbxpNvlkqUsgpnPbaqm
   gl1YkNGVG189fRvHJjns/96ywDjZgeBialGp125gJCMmyfWSZqJLwwOJR
   mCR8NXrJf6cpfYhN2LgVOg1teOkAq/fP9djE40OmXusL3982czmUwEhkd
   aShkjhixtRtMUwRmkph4zbJYSG+jQRukn7PW2KEiqG9mge5FcPkBc1nWa
   Tgf2z26IPM+s+NvIrcs11F5jwaXJNsxL0RHo8/paEVv3eQICPcrMAQ6Tx
   Q==;
X-CSE-ConnectionGUID: +IymhOFMQSuGB08nc2sQqg==
X-CSE-MsgGUID: PABimxZWTQ2eWxZniONLeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5118573"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5118573"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:48:47 -0800
X-CSE-ConnectionGUID: AncPhlNpTvajIEOV4zpP6g==
X-CSE-MsgGUID: IrzYBPZESJSC5XikGbRY4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13570728"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa003.jf.intel.com with ESMTP; 02 Dec 2026 19:48:45 -0800
Date: Thu, 3 Dec 2026 11:37:44 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Xiang Mei <xmei5@asu.edu>
Cc: Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>,
	Moritz Fischer <mdf@kernel.org>, linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org, Yang Zi <2959243019@qq.com>,
	co+9f3b5ea84e1e6799@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH v2] fpga: dfl: Fix NULL pointer dereference in
 dfl_fpga_feature_devs_enumerate()
Message-ID: <axDkCNuqvEWC0uHH@yilunxu-OptiPlex-7050>
References: <20261130230215.673652-1-xmei5@asu.edu>
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130230215.673652-1-xmei5@asu.edu>

On Mon, Nov 30, 2026 at 04:02:15PM -0700, Xiang Mei wrote:
> From: Yang Zi <2959243019@qq.com>
> 
> The build_info struct (binfo) is zeroed by devm_kzalloc(), but its
> sub_features list head is not initialized there; INIT_LIST_HEAD() is only
> called later inside parse_feature_fiu().  If parsing ends without ever
> reaching parse_feature_fiu() (for example, when every feature header in
> the list is an unsupported type), binfo->sub_features is still all-zero

Have you hit the issue on any real device, or do you know which device
has the all-unsupported feature header?

> instead of a valid empty list head.
> 
> build_info_free() then runs list_for_each_entry_safe() over that list,
> which reads head->next == NULL and dereferences a NULL pointer.
> 
> KASAN report:
> 
>     BUG: KASAN: null-ptr-deref in build_info_free drivers/fpga/dfl.c:950 [inline]
>     BUG: KASAN: null-ptr-deref in dfl_fpga_feature_devs_enumerate+0x59ba/0x60d0 drivers/fpga/dfl.c:1611
>     Read of size 8 at addr 0000000000000000 by task syz.0.2/1096
> 
> Initialize binfo->sub_features right after allocating binfo so that
> build_info_free() and the other sub_features consumers always see a valid
> list head.
> 
> Fixes: 59c265babab6 ("fpga: dfl: store platform device id in feature device data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yang Zi <2959243019@qq.com>
> Reported-by: co+9f3b5ea84e1e6799@bugs.sh
> Tested-by: Xiang Mei <xmei5@asu.edu>
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
> v2 (resent by Xiang Mei on Yang Zi's behalf):
>  - Fix the whitespace-damaged diff of v1 so it applies; code unchanged.
>  - Add Fixes: and Cc: stable.
>  I hit the same bug independently and reproduced it in QEMU (ivshmem-plain
>  bound to dfl-pci via new_id); this patch fixes it.
> v1: https://lore.kernel.org/all/tencent_EFA15EDE0B67CF3347A9EFD9A05E6A620D08@qq.com/
> 
>  drivers/fpga/dfl.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
> index 6f5fa7b2fc54..700540ffd31e 100644
> --- a/drivers/fpga/dfl.c
> +++ b/drivers/fpga/dfl.c
> @@ -1589,6 +1589,8 @@ dfl_fpga_feature_devs_enumerate(struct dfl_fpga_enum_info *info)
>  		goto unregister_region_exit;
>  	}
>  
> +	INIT_LIST_HEAD(&binfo->sub_features);
> +
>  	binfo->type = DFL_ID_MAX;
>  	binfo->dev = info->dev;
>  	binfo->cdev = cdev;
> -- 
> 2.43.0
> 
> 
