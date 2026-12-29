Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519012;
	b=qm90uyMxDg4XXG8wy50iNCgk+kaFlI0kiKw02LUAV8YovcuT3b4alnUJLMw0oT3GsZVD
	 6rQ+WvMP9lvX/ESVyfHkPn3FCSDKdEr4Om9NkhPdlpLIBBKq3CLf10DMsmC2Yrm4qUWJK
	 Typ2+p++o2QbNArKc6pO/IYo/UvwVrOqJ8uWzQTdduw7EsYtzje91F1D+Wds9yqC+wQSq
	 EiTaWQaoE+mo9dOHeIpIYyCVl0E6S6qxPpRkPvxBAxH2mfYl+TJOiZ+soCqipp/Qwx11b
	 MuPUQlVA96BVeQ81BqKLcvw00Ano0sdN7rA3th29nkIBA/MpgGcIblA/xg5kT+Gjt4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519012;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fz8+DRxPdtgkto4afBnjG+yZ67kx1DZwdSC0ZsnW2k8=;
	b=f/Xa07J4g8ZN8k4lLBC64rOBClHOJz51NnSMn0OC+fvb/b1rlL1zBjLJYx5FVaoHz6GM
	 4kp8i5GlB8K94oSD87VqVlq8cSigfbnroW0zBbHm6idMhuF+TRfNu9Yxgnd3SfjkVL+hS
	 qeZE9E/k+9c9qj4t0eh2XbsKUZf19slaPmWMrUkqqqf1jHPrQ0Mmj8Q1jsxFysZxQouZX
	 GYvvratWMQUMFqrd4M4cAVmY8NBS2NSeLK4enab1sQSpAZTPVYPPChBnXNbu/LWwXzbws
	 4CtMNb5L3/MfxLs24Ui8DSbnZhG96UCW4HGDA6ouRWmarN1kby05qY0KPFOAqDnDHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GO7DeI59;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5BB606A31F;
	Tue, 29 Dec 2026 04:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GO7DeI59
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798519011; x=1830055011;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fz8+DRxPdtgkto4afBnjG+yZ67kx1DZwdSC0ZsnW2k8=;
  b=GO7DeI59fTK95B3wU/+hxQg5hHkjMCwTJnv19/l4Ybwwj8wyYV2gFb70
   qcZMpreNyAOzBFDd8S/9gHDnurSHTn2FXll4SaqGezgv816IeexLpguJ9
   iy1XDq8s0VJ1Lg+wF9ecrdexSTcgJ6PPDTHPxGgw3uZwkZc9ZaCKXH81E
   4BCjZIMGdGBsyL8CAMAp2wzSTliQCfL4vv5O4CWkdLhhEaUXCMqfDNmUV
   Ai2zFbwzJwBodgqxllQMjZcYZw9aac4WdaLNbMxDPew22GBy47PlxWdXK
   T1LQDNtC0029x5JTRYjr7njNHfg1kTDFujvHtAFKM/uumgcdo+e4d14Pl
   g==;
X-CSE-ConnectionGUID: KPv2l5VGS0aquSGH2LGcsQ==
X-CSE-MsgGUID: NazSuMGRSj+8mjYekIxkBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7589615"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7589615"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 20:36:50 -0800
X-CSE-ConnectionGUID: zPOXmo7OTGKM1XHr7U7BJw==
X-CSE-MsgGUID: vj0KDbUFSYmSKEn4zLpgAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20310454"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa008.fm.intel.com with ESMTP; 28 Dec 2026 20:36:48 -0800
Date: Tue, 29 Dec 2026 12:22:08 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "NG, TZE YEE" <tze.yee.ng@altera.com>
Cc: Moritz Fischer <mdf@kernel.org>, Xu Yilun <yilun.xu@intel.com>,
	Tom Rix <trix@redhat.com>, linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fpga: altera-cvp: Handle truncated bitstream with
 padding buffer
Message-ID: <azM1cNh2zulz+U1W@yilunxu-OptiPlex-7050>
References: <3c1bb384cb9cd5bb35b3c7e68a4feab95ef4ad60.1794987679.git.tze.yee.ng@altera.com>
 <awriD1uAiBgmq0Rk@yilunxu-OptiPlex-7050>
 <17e00dfd-c744-45e3-aba9-e404210bc481@altera.com>
 <axATq9NJip66ac8Y@yilunxu-OptiPlex-7050>
 <bfdd3c1a-70e4-4839-873b-ca21e488ebc7@altera.com>
 <ay3iZiJ/TviKTYGX@yilunxu-OptiPlex-7050>
 <5442c78f-a229-4374-8af1-0a60ce43f33f@altera.com>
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
In-Reply-To: <5442c78f-a229-4374-8af1-0a60ce43f33f@altera.com>

On Tue, Dec 29, 2026 at 09:48:44AM +0800, NG, TZE YEE wrote:
> Hi Yilun,
> 
> On 25/12/2026 11:26 am, Xu Yilun wrote:
> > > > The corrupted image are expected to fail, is it? As you said the
> > > > firmware can already fail the case correctly. Why adding zero words?
> > > 
> > > Yes, a broken image is expected to fail, and the padding does not make
> > > it pass.
> > > 
> > > The rule is on the transfer between the host and the device, not on the
> > > image. The CvP specification says:
> > > 
> > >    The device transfers data between internal elements in exactly 4096
> > >    byte blocks. [...] the internal FIFO sizes combined with the Credit
> > >    Tracking Mechanism [...] drive the requirement that transfers occur in
> > >    4096 byte blocks. Sending less than 4096 bytes at a time can result in
> > >    a CVP stall due to a DMA waiting for completion.
> > > 
> > > This is a hardware requirement of the CvP host interface, set by the
> > > device's internal FIFO sizes and credit tracking. The driver splits the
> > > image into blocks and sends one block per credit, so keeping every block
> > > at 4096 bytes is the driver's job, whatever the image contains. Today
> > > the driver sends the last block with only the remaining bytes, which
> > > breaks this requirement whenever the image size is not a multiple of
> > > 4096.
> > > 
> > > The firmware can only fail an image on data it receives. A short last
> > > block can leave its DMA waiting for the rest of the block, as the
> > > specification describes, so the firmware may never raise
> > > CVP_CONFIG_ERROR and the device cannot be reconfigured. With the zero
> > > words, the firmware receives a full block, finds the image is bad and
> > > raises CVP_CONFIG_ERROR.
> > 
> > The driver has found a broken image, it makes it look like a good image
> > and give the firmware an intelligent test, why?
> > 
> > > 
> > > Valid images are always a multiple of 4096 bytes, so the padding never
> > > triggers for them. The driver already zero-fills the last 1-3 bytes up
> > > to a full word; this extends it to a full block.
> > 
> > OK. You said a valid image are alway aligned, so I believe any padding
> > is a mistake.
> 
> Agreed. Since a valid image is always a multiple of 4096 bytes, the
> driver can tell a misaligned image is broken by itself, so there is no
> reason to pad it and send it to the firmware.
> 
> For v4, I plan to drop the padding and reject such an image in
> altera_cvp_write() before any data is sent. CvP mode was already entered
> in write_init(), so the session is torn down before returning.
> 
> The check only applies to credit-based (V2) devices; V1 devices transfer
> one word at a time and are not affected.

Isn't the word unalignment for V1 also invalid?

> The CVP_CONFIG_ERROR change in
> write_complete() stays as in v3.
> 
> I'll send it as v4.
> 
> Thanks,
> Tze Yee
