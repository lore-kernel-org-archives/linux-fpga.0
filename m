Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270737;
	b=PCvDFGdsI0z0fcxiN9aRbTYLnKaRyZTYNuWhxBF5XkAo0tzaPyiL7qkO9ps1WEUaLjTE
	 z9LIDJOgq8xN0wGY/gHqtxNweoVMPGbmulWoAtTD504+kaT6L0mnGvB/ryvd4cPG//dFE
	 QzSV6nBkGyZT0vm402xuO2O0DjP+yvt7vqL4pxQIqVNabYx4Pxhk+npiEsVum6vi/dUdd
	 33+5lZ1bpQmEtVhzH9t1itt5sZn/Gy2FFdjlfiwCMLJNxqifCt+/05S8WkPpUU0UOQ6Es
	 oiGYJJsbA2FspAwVOahwEbJWHq77hjYJX1Xo9NexYrN5lwQydrUtSI3jMU+nkO11AVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270737;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RES3o0VTwFfopXUEyNsANGvHi/6UoXZAk+0kXPlaoOI=;
	b=uI+lHig2d+JDvwiHD+Ar/OzPLGoVIo6ISU5GqY5GQF9C07hNR1m8Ymp7TspS+ZZcrPI+
	 cLQk2XAL3bDorbeWala8RaiA2hT+FY2PaZUZ8fNg2zAyhgJ0EZm8rkw+utBdDCnJFU/mL
	 8uDRfbrfQXY86Wwki93vs6L7rq98hxma5D43AMdsUc1hWvDpJDGDw77rxRyH0h7rtOWM4
	 dfjEmnRIfHBqGza5I4PxUaY5VTlSBwclIewEd4t5NzlYfwMxvnLnANiyG3vmudVSpKubO
	 l9/nd28Q+V9I1DeBdL6jyBL8MDDaao6/A+M8VIAMlMgufHB0cEq2bmlpCknZqfhn39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iIG6aW+I;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB55606A322;
	Thu,  3 Dec 2026 04:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iIG6aW+I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=RE
	S3o0VTwFfopXUEyNsANGvHi/6UoXZAk+0kXPlaoOI=; b=iIG6aW+IKzjHJEm+Wk
	fmESsKl13E/fFDWbGa/xgVZOi//TCPRfKpeb2mSFzY8LhIFGmJGHHbQu/fpgfufC
	0UJxfJU7dYO/l+81bSc1FUjL+ImYSjINXpl+Lx5bOCRHQa9Sgrkoy+3sJmdyfpdQ
	CaykRIi3mgiIeiLrhGARK6ZSY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3P8tx6hBrwlTBMw--.56052S2;
	Thu, 03 Dec 2026 12:05:06 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: Pengpeng Hou <hppiscas@163.com>,
	Moritz Fischer <mdf@kernel.org>,
	Tom Rix <trix@redhat.com>,
	Alan Tull <atull@opensource.altera.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fpga: socfpga-a10: Propagate DCLK completion timeouts
Date: Thu,  3 Dec 2026 12:05:03 +0800
Message-ID: <20261203040503.72964-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ap2OljjMRZehVISA@yilunxu-OptiPlex-7050>
References: <20260906033900.84849-1-hppiscas@163.com> <ap2OljjMRZehVISA@yilunxu-OptiPlex-7050>
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3P8tx6hBrwlTBMw--.56052S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUYeOpDUUUU
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hK1fmsQ6nJ2agAA3I

Hi Yilun,

I don't have a runtime failure to report. I was looking at the DCLK
timeout in isolation and didn't show a case where the final status
checks report success after programming has actually failed. That
isn't enough to justify changing this one step. Please drop the patch.

Thanks,
Pengpeng

