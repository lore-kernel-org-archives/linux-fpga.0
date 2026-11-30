Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079739;
	b=b8BmlqeaYGGk6qhm9BJ6ixlUesEYcbiUO4Wl8bq2mZVhBQsQcZodRz/DSE8Asgi0QZZc
	 M/0z2Eq6ChLPZgzaiwROUC+F9aGiKZCTWtt5RxRvvGZrBXR1nvsbCOEANN+XbC3/lb6B+
	 QxBtNtK0A9YRWDDMnldoBiQ6K7v2QIVKx0FAAMV7jXWEKoWLMrpoifR0gm2+bK/nx7dHE
	 bg1t7JZKt283EmchafW8fIDDPVbIvXlpOkPJM89EEU92zIBBxBtcHbNuaPyFPvP/4sfUu
	 E98ghBXwlktQRQgZ0CcKLO44CEGcFRJv2srcglhMuDQWct/zWG4ZEy4kuQoqP6ClUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
	b=vL6hUCfo08CK0HJxq97K0NBknkzZBF34Gah8GPEw2VbJe2FZ1q+j7B+gU1jJzt4Q7vKy
	 T32ojWWcoUUb8VsuZMFNHJhZNoqdz58eEYM874O8rfgalomSODnO1PqwtcZvuF40fEaNB
	 NmsFYzW156pB2aZG28ORO1aPyZJ9aUJlDNvnqhsvYq8DnQ6iN1KJ3vR6YMybKXe9Oezsp
	 ripJ3E92/AEC5/YPj7q2vfiKje06pspYZuXuDc8HOKxVxKA/C+4v6kHyr0EwGtdyuafGD
	 hRxD4iBFDeis5br1wxj50Si2DTmZb4Z3HvQSrVuoF3FiaGdHCsna78b1bAUfiXdJWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=TBXsR3ZG;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3ABD606A32E
	for <linux-fpga@vger.kernel.org>; Mon, 30 Nov 2026 23:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3ABD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=TBXsR3ZG
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so18171415c88.0
        for <linux-fpga@vger.kernel.org>; Mon, 30 Nov 2026 15:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796079738; x=1796684538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
        b=TBXsR3ZGEHJPyhQ9mFQT8EWnDsGap9ht2YtpObwRlMzFFpraH7J8TCWWLihoIUNT45
         kTSJ8CC839ugmjrNxm7jmxCHhg2Du/eM8SR7wijkFzmnZk8qHly9xXfqo4Js3WxPGXF3
         0aVyQlYGq7Lt2XsSS74aiJ3+l9U8Hd11qz4OGnVt81hUolaw9jqxxvb0113H+dgfErwv
         Q5WcK22HlEvK0N9KuZBWNf7FLuwhbCBAxcEGTiFXB+9Qut6ytSl5Cm1y5EbbTzAHfJzP
         etx/mcuCpDyBKiqp8za1RSng7/x32TgULvBIfaktlkf+f/X3eLnaN0BkSg2j/LvlOM6Y
         2xpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079738; x=1796684538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8w8rGLdMctPczgiB49iA3mUsjKZqDMDWlGd9JdiOSw=;
        b=M3JZUBHqWJBSTup+2ouxKvLSk5E1o39vX269dKoeZFDOdfdnMQEfbkhPGLJ5pIh5qK
         QYYKzptvgKfKzcGhiE4zfkDeQMn9vEHGUAXm45D3mOtutnQX3xMTvZRHJDyi0cgezrRX
         Ai5orv//ZSF6pk6Lu3iXJFvjLdSkqk6bU7aouiOt7ZkH9SLVyh0+Rt9wl2cnNGyzqXxI
         dwTcZMXJU9RuOL87taTQE7m2xCGk/ZNq4z8D96nPWgt9aB/JM20u7bNfNSBTLBg5/dgn
         lgMW+BPy550WYCcaHnzUsB8wun1yl7BtiGg1OfzJ19AtkEhvWhNqCphg4KuWRzxmXVQp
         z5dA==
X-Forwarded-Encrypted: i=1; AL+hErHyxVwGMuwngOxwghtgOBTUpuKy6PA6WLMnHcZA9SzmLNvvZGieZKciDKQ5AaJR9MAowx0xeG4FPThg@vger.kernel.org
X-Gm-Message-State: APuU4Z/UkfksAN4og7wp4FcohsrR063+HlmdOyN3N5c10fbFYHYFdK5z
	PRmJicit2SWN7qb6N9WW4/ACDd5yYShBjB9RPEGRzVCtIQbafVptph3Pa4yf6FWPgA==
X-Gm-Gg: AZFdTZcnic52lU33wq6XbmSlqy3rQj4x/s8TuisOwNZ64FHq3L00TDVjxKs0KqA+2cF
	VczPvgg3loS3Zb8ylhHZ/hET9DySviBH1QfZbsjKq/uQb7f8E+nUnX43JTRJ8XOBiNcJ4kwyHtm
	aLl9t9/hDBEOuS0i6OkH7/iLjYwvX1M1O7M/SXV1rKWdXk9uK9c1v5GHSN4emLYEOTntQq+Txmb
	vB84uhjqE5hi6denDlYIUURe0tSgooRQkQ0QE4mysCHV6u2PNaAHRV6MNHLVBiNxl1BpLq65/+V
	Ub8sF7o2TbFliZmn+x88UhA5h/dn1WGsU8cfskURe+xWJ3XY3ZaaE2kKTH2nOWQkG0yEA37G49r
	46KChVXSW/5XKpHu1DdpnqZfaFl7XhdkE3FRYOznpcrbwch7NHvkiD0yZy5TV9HlUrb0Pt5a8qY
	ax7j3aNixzpupHUobzNp5QpLqNgEiUclkBkmUXsK/uywd7NlB0krnBG/ROzrmidsSC2JSSy+V8j
	nhlbZkTLVoPaGQvMTK1BPwRP84TfFgQ4PTKeEBk5vcRr0ZybcYgi91jTb/EtN8+v5GTODW6CTrg
	NIAK3AI3wntKDkbLfFfy1SXOk0DufTGhVjDtEcNBYUA1VHL0gVV4Rkn7zWUcoyOcOQZS
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr25240956eec.35.1796079737832;
        Mon, 30 Nov 2026 15:02:17 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm29157057eec.27.2026.11.30.15.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:02:17 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Xu Yilun <yilun.xu@intel.com>,
	Tom Rix <trix@redhat.com>,
	Moritz Fischer <mdf@kernel.org>
Cc: Xu Yilun <yilun.xu@linux.intel.com>,
	linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yang Zi <2959243019@qq.com>,
	co+9f3b5ea84e1e6799@bugs.sh,
	stable@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH v2] fpga: dfl: Fix NULL pointer dereference in dfl_fpga_feature_devs_enumerate()
Date: Mon, 30 Nov 2026 16:02:15 -0700
Message-ID: <20261130230215.673652-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

From: Yang Zi <2959243019@qq.com>

The build_info struct (binfo) is zeroed by devm_kzalloc(), but its
sub_features list head is not initialized there; INIT_LIST_HEAD() is only
called later inside parse_feature_fiu().  If parsing ends without ever
reaching parse_feature_fiu() (for example, when every feature header in
the list is an unsupported type), binfo->sub_features is still all-zero
instead of a valid empty list head.

build_info_free() then runs list_for_each_entry_safe() over that list,
which reads head->next == NULL and dereferences a NULL pointer.

KASAN report:

    BUG: KASAN: null-ptr-deref in build_info_free drivers/fpga/dfl.c:950 [inline]
    BUG: KASAN: null-ptr-deref in dfl_fpga_feature_devs_enumerate+0x59ba/0x60d0 drivers/fpga/dfl.c:1611
    Read of size 8 at addr 0000000000000000 by task syz.0.2/1096

Initialize binfo->sub_features right after allocating binfo so that
build_info_free() and the other sub_features consumers always see a valid
list head.

Fixes: 59c265babab6 ("fpga: dfl: store platform device id in feature device data")
Cc: stable@vger.kernel.org
Signed-off-by: Yang Zi <2959243019@qq.com>
Reported-by: co+9f3b5ea84e1e6799@bugs.sh
Tested-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
v2 (resent by Xiang Mei on Yang Zi's behalf):
 - Fix the whitespace-damaged diff of v1 so it applies; code unchanged.
 - Add Fixes: and Cc: stable.
 I hit the same bug independently and reproduced it in QEMU (ivshmem-plain
 bound to dfl-pci via new_id); this patch fixes it.
v1: https://lore.kernel.org/all/tencent_EFA15EDE0B67CF3347A9EFD9A05E6A620D08@qq.com/

 drivers/fpga/dfl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
index 6f5fa7b2fc54..700540ffd31e 100644
--- a/drivers/fpga/dfl.c
+++ b/drivers/fpga/dfl.c
@@ -1589,6 +1589,8 @@ dfl_fpga_feature_devs_enumerate(struct dfl_fpga_enum_info *info)
 		goto unregister_region_exit;
 	}
 
+	INIT_LIST_HEAD(&binfo->sub_features);
+
 	binfo->type = DFL_ID_MAX;
 	binfo->dev = info->dev;
 	binfo->cdev = cdev;
-- 
2.43.0

