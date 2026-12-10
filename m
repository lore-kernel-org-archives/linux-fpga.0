Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912680;
	b=NUMMWyjO6xpGjku04u9zf16aYJql1u6lLeX29o70pRS3zaQ6Q4IEq/Eg2Va1MW3NIxKe
	 DdGGVn+wDNbjWrwumUyi0w9F2/W7KKBfrJXZrlpdVBMricgy94vsxpBgircS1+wTploga
	 HKcGGGNI900r/PKvDRD9aoj1nn6a4AmpQiFD8Ahtyo5OOb5u3M7dCvg8uVI6N71VMBCEC
	 nnM8eLyjdWs838uUPFbtRcVPF/FIoGCJu2uwxOxazmaW3+aqJWlUV+LIuJMPZt/+xbx8e
	 WdPnA93bS3DYFcBbGBaAZfjQ0rDDsdbtasY3Nc6Zs04qeEdFLrJACf5pFpRbcuPu5HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912680;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=acIqP6+C3KxOV2rxnN3qPTCzJ39b7CCDR9AwdibpB9E=;
	b=mxoTLqpM1GoVmBnDsnrXWZlPVGGKMOiwp387B8wEXnsD5cRUDCYuQ/hfovInnwVyjYsu
	 6W+4FfuNITNSyKwE3XsMGoxyt5PA9HdaZbZiP0pJn3OI9ZHhyul7x1IeCUoTYkia53IhR
	 pPIcnvjBc8TtEHD4FvroxeuEbSsT1RoJivdGAh1XnEgl8s81Y+kEH2J3aPMkhcThM3+gs
	 i4+cFAx7f9rvW7K+LTo+vPUiBJRF2EOayNqTLIz6Xr0XddC0Sq090qLGlOYCvysHCkJK2
	 MuGx4V/8aJswZAVs4uUQN2EkQrePNlP3kEMXFGmOLAZC0rGMGCElxqjPc98VoSqEEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OaAyPsCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ED6606A327
	for <linux-fpga@vger.kernel.org>; Thu, 10 Dec 2026 14:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OaAyPsCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9ECF1F0092B;
	Thu, 10 Dec 2026 14:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912680;
	bh=acIqP6+C3KxOV2rxnN3qPTCzJ39b7CCDR9AwdibpB9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OaAyPsCfleY7764GhaOWUR+9ypaxA/qbabiq1eug/SNDfVvL/Nmm+AG+I8Pk0KZpH
	 ap97ox/AlmrrcnAQs1A5K7vAqVACG1WbQqJYMYuGvr2uONjeUIZ0hGAFyMV9JmAeQa
	 M2JlmdbPp9YcBN98KGb2PPpUhazHDHWsrx6LsZlE=
Date: Thu, 10 Dec 2026 15:14:09 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: yilun.xu@intel.com, linux-fpga@vger.kernel.org, mdf@kernel.org
Subject: Re: [GIT PULL] FPGA Manager changes for 7.5-rc1
Message-ID: <2026121052-antarctic-stingily-7f0b@gregkh>
References: <axgbxgCqht7bTncC@yilunxu-OptiPlex-7050>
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
In-Reply-To: <axgbxgCqht7bTncC@yilunxu-OptiPlex-7050>

On Tue, Dec 08, 2026 at 11:01:26PM +0800, Xu Yilun wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/fpga/linux-fpga tags/fpga-for-7.5-rc1

Note, your key has expired :(

Anyway, now pulled and pushed out, thanks.

greg k-h
