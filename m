Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742796;
	b=UiPO5PK/6cZgdXMKTIIHPYixjSJJby2u0XhXNZYQOP8bPwNeycfL3tGIYcsszX8zgps8
	 aj5tOzcsCC5YrzuIXgEEQeO70n/UY9EyBiqEtOThZmaCBYSFGZ2jXPBf3QjnOhihQO59r
	 2EJ7iPhmIGF18k4nNgL6RPm30h1BKlSoqzDKWOER7SvcEcWd8j9Zbj/AqGSXItvP0LJ/A
	 BX6EOFWkp28DcslSfIXfTAPZZ2GThfxyqeKqKii2wOsamuFCGELQS64d714GoYihaZ2Fk
	 g6EMu9YU30vAPILUpM4JictrkGSiZtYXlVdfuIS3X3LeksCegGpR1QYz5ATl8UsADIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742796;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=IpliLqg2y6gEcmO3ylbIsrF2xlBz5/O8IOcjeX/NqCc=;
	b=d/mF3kmkuMtp0rEvHDtv620odhmC93ml3i5TbpleE29lk4amJ6duS3Q6nLNbejeQ5rUc
	 u14AB/Kv2Ptd+Z6m9gNhAMUC27I0Zbc+zQVTqOyXU6rxujxTWsYG2P1bOJmRcvTEU6SVp
	 Nu125weM0z1YU7kNUH6fmUD3RmxJgN5QbDdzkXfoCXvfCmogNmSVluCF+iMh5dgomu0o7
	 5SM9PDq6FaLRQyF/ns4rku47UVAMSCjymhN+oHQylqp3YFeJWHG0gspIDj6/aAQ34DaCm
	 11Cj7OKU4bb92IUqvgrIhmry1waiFzN5Lr8lsCyNhGUGfevUALEU/t1z2g4mwaj8jag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EV4lAgDb;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EF7606A31D
	for <linux-fpga@vger.kernel.org>; Tue,  8 Dec 2026 15:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EV4lAgDb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796742796; x=1828278796;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8h+0mLLwkzarY8DIUVUIKi1/Z4JhM4G50s2a9T5QIpI=;
  b=EV4lAgDbmhI8J0UFL1vRmvm4IZ4W6iNJdTGs25TRj1/6hK4KyeYKeI98
   A3v1UQUNwLBWwy8xxUBDj+kCo+UZUPKLCVefGMmL1ESg0HV2ijtHKL/K+
   5ArWYagUQ6CmFyed/xOupix1LkKflN/6yWeb9z8IMYS5gXRhz1GosdO8I
   NzSqqoaCkNCf1pulpGBuICRN38nRqcKKAp75+LZYgu3ezfEUT51BnutFB
   MkiYK14ho7Xa9CdWbU3BBi4xGeTVQVSa2hEzidN9ZVov7WwIdNiuuklCD
   GaqxSCQDVt5TiCSEYIptFIbEliR2oY0Nsp/Wl9v9XyNZQBluEEAQEdPtN
   Q==;
X-CSE-ConnectionGUID: LUQH5fUmTniDofb9hoDk8Q==
X-CSE-MsgGUID: 9J4omMqHSTm0m/UdXTFeQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="252143"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="252143"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:13:15 -0800
X-CSE-ConnectionGUID: KArV9kvvRsaVSXJgGY1G8g==
X-CSE-MsgGUID: 1f4vEHozT8e6PHXXZLsGsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14799721"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa004.jf.intel.com with ESMTP; 08 Dec 2026 07:13:13 -0800
Date: Tue, 8 Dec 2026 23:01:26 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: gregkh@linuxfoundation.org
Cc: yilun.xu@linux.intel.com, yilun.xu@intel.com,
	linux-fpga@vger.kernel.org, mdf@kernel.org
Subject: [GIT PULL] FPGA Manager changes for 7.5-rc1
Message-ID: <axgbxgCqht7bTncC@yilunxu-OptiPlex-7050>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/fpga/linux-fpga tags/fpga-for-7.5-rc1

for you to fetch changes up to 1478eda5f0fb9fccb20ccbb33d0dbc78bc73237a:

  fpga: altera-hps2fpga: Fix reset control leak (2026-11-14 23:14:04 +0800)

----------------------------------------------------------------
FPGA Manager changes for 7.5-rc1

- Tanmay's change correctly recovers Altera device from illegal request.
- Nazim's change add credit register support for Altera Agilex5 device.
- Xiangwu's change fixes reset control resource leak.

All patches have been reviewed on the mailing list, and have been in the
last linux-next releases (as part of our for-next branch).

Signed-off-by: Xu Yilun <yilun.xu@intel.com>

----------------------------------------------------------------
Nazim Amirul (1):
      fpga: altera-cvp: Add Agilex5 CVP credit register support

Tanmay Kathpalia (1):
      fpga: altera-freeze-bridge: clear all illegal request bits

Xiangwu Lai (1):
      fpga: altera-hps2fpga: Fix reset control leak

 drivers/fpga/altera-cvp.c           | 72 ++++++++++++++++++++++++++++++-------
 drivers/fpga/altera-freeze-bridge.c |  2 +-
 drivers/fpga/altera-hps2fpga.c      |  3 +-
 3 files changed, 62 insertions(+), 15 deletions(-)
