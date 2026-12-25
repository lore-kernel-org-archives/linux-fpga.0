Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170039;
	b=PHdIChZPSJimCa/VVCjD3tu2ZPCwUYV/djEKM4nqkbOKb7zgkxChjGwTbIn0LZpdzchJ
	 Y9U73Np4D9S1NgxLwYuzwGF1G1tnAE6KjiJI0ludV+UV93JrU9uY9UqGzWzcykcbolMIu
	 vB6GBIpWr6hoAFiVY0KO8oupU2d9yGltNVfnQrPrVNxQJ5z/AowKxZSNWOfKljKOZRILQ
	 q+r0AP77jMUxnF3k2/oFatN/PXDwbb1SvSYW/oV3dgw2hqb2q1e8eCk/hx9MwNpjKms6/
	 qWrBy7JHGFCzH+YtCAIQwmhSNTTbjBRIjosBKJ/SCe2KHHCU5bFHs1pD+1FQ6apPKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170039;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XwooxKtIAM9uUpD9hma+GUOLFDXIFvjQMbUffWKluIc=;
	b=TTklWYwBnjkb1YJ46vONpDoeqcfWmq76wrl/lTxmQZAFu/rv+TMe5W3W7i9gQ+Kdrt2i
	 esiQDpofY9C/ytQpPLOW3NGD6HGX7IcmD9iWzhg9BKqeVJChESMr8Rdf9M8hObM2nOsaa
	 DzPcoA4sJYX6sA3sbNx/uwVx0PM3VBMBBMGgShsB7z0ogEjQavik5h9ldfsAkH+3VaU73
	 smORu+7wArgIcRjrQkyCK38Rq9T+KXdQeL75uyPDzohppmZTfRTazhzVSzRLm6DEKC2FQ
	 C5s/e3InUrRaT8qMsPUjHi9AbZ31nowGvmpx2A75syjuoaaqAkwvmLCbynbmm+QrPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EWvIHGov;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1454606A31A;
	Fri, 25 Dec 2026 03:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1454606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EWvIHGov
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798170039; x=1829706039;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=r/ZzJYa0XpEaC6R7dXh0/m5afoRUiqhuSZOLMlGD39A=;
  b=EWvIHGovgP7cJKdDLCdGjqeadR0rX1CC0Pe/hknN/81t219+3XDLmF/N
   NkFhXWGJl2traWtggSQBLU5WjYEliWoNSPeIEy1D0KhZ/CmLosKqIICbG
   x9WMFuuuPm3Tzb8+mxjsoZGggFqtudtjmofvx1q9LILNzxR7X2GsRLKgk
   ZBXfNbQMNbF7Abk4gjXQlR+pnjJILfxIveUxbIqgeMEbAsy+5jPqwYVj4
   gym+/mzpDkdL5VNpjXHYhmFuNV8cCEXHWubhoGIiTF6NKkc6AcmlGSs0Q
   htosAJZsa+5fEtMZ66kcrb3CvdtZXkrCV6GLCfDkJ9MA3k5BzcJ2b0jPc
   A==;
X-CSE-ConnectionGUID: G52NE3hiQRS8D62KGrwCFA==
X-CSE-MsgGUID: CbefQspeQKeP6ebkbDwhkg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="264198"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="264198"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 19:40:38 -0800
X-CSE-ConnectionGUID: gmwiMD1dS6CwJkgj1Qp1nQ==
X-CSE-MsgGUID: wPphVuB1TZSDFIJBlLMTVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="11240209"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa010.jf.intel.com with ESMTP; 24 Dec 2026 19:40:37 -0800
Date: Fri, 25 Dec 2026 11:26:30 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "NG, TZE YEE" <tze.yee.ng@altera.com>
Cc: Moritz Fischer <mdf@kernel.org>, Xu Yilun <yilun.xu@intel.com>,
	Tom Rix <trix@redhat.com>, linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fpga: altera-cvp: Handle truncated bitstream with
 padding buffer
Message-ID: <ay3iZiJ/TviKTYGX@yilunxu-OptiPlex-7050>
References: <3c1bb384cb9cd5bb35b3c7e68a4feab95ef4ad60.1794987679.git.tze.yee.ng@altera.com>
 <awriD1uAiBgmq0Rk@yilunxu-OptiPlex-7050>
 <17e00dfd-c744-45e3-aba9-e404210bc481@altera.com>
 <axATq9NJip66ac8Y@yilunxu-OptiPlex-7050>
 <bfdd3c1a-70e4-4839-873b-ca21e488ebc7@altera.com>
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
In-Reply-To: <bfdd3c1a-70e4-4839-873b-ca21e488ebc7@altera.com>

> > The corrupted image are expected to fail, is it? As you said the
> > firmware can already fail the case correctly. Why adding zero words?
> 
> Yes, a broken image is expected to fail, and the padding does not make
> it pass.
> 
> The rule is on the transfer between the host and the device, not on the
> image. The CvP specification says:
> 
>   The device transfers data between internal elements in exactly 4096
>   byte blocks. [...] the internal FIFO sizes combined with the Credit
>   Tracking Mechanism [...] drive the requirement that transfers occur in
>   4096 byte blocks. Sending less than 4096 bytes at a time can result in
>   a CVP stall due to a DMA waiting for completion.
> 
> This is a hardware requirement of the CvP host interface, set by the
> device's internal FIFO sizes and credit tracking. The driver splits the
> image into blocks and sends one block per credit, so keeping every block
> at 4096 bytes is the driver's job, whatever the image contains. Today
> the driver sends the last block with only the remaining bytes, which
> breaks this requirement whenever the image size is not a multiple of
> 4096.
> 
> The firmware can only fail an image on data it receives. A short last
> block can leave its DMA waiting for the rest of the block, as the
> specification describes, so the firmware may never raise
> CVP_CONFIG_ERROR and the device cannot be reconfigured. With the zero
> words, the firmware receives a full block, finds the image is bad and
> raises CVP_CONFIG_ERROR.

The driver has found a broken image, it makes it look like a good image
and give the firmware an intelligent test, why?

> 
> Valid images are always a multiple of 4096 bytes, so the padding never
> triggers for them. The driver already zero-fills the last 1-3 bytes up
> to a full word; this extends it to a full block.

OK. You said a valid image are alway aligned, so I believe any padding
is a mistake.
