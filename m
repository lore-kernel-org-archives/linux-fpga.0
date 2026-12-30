Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618246;
	b=4DIeJqmqlGT233WRDszT6GR9c2HWoCopLLLEWejhWYB9iXU8/mjXADcg0UXFoNqaEyOe
	 uaKCW3K6ptxg7NVDgAHDzOKjAwYANpREXaZl4F7lSP8JoPFRLU/KZ05lsgbkGHyqasWZE
	 A6P4yYo3OH7qEmQhPs54OXf7BAqkfRaOgfDOTjBcZedFJReaFi3oAKQSlaYYvw/M1sG0P
	 XQcrmar8uCb/f86O0ssqII+DVzg28qPDiQURR5Mquyb5ldtsQg7djd2pHw1ahLorBOxqs
	 1H7XaZZXPLWeFxmZEmSm8Dpo+HqjTFOqYOd3ej5MBI7+doHFc5BpzNZEFdwkb+VTMuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618246;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:Message-Id:
	 X-Coremail-Antispam:X-Originating-IP:Date:X-CM-SenderInfo;
	bh=kvqBJ/ulRgj0qUNewYo2Y02sMv9atvmjM1DBZXTI0EM=;
	b=h+F5fNP4Gz5+SZ/wHotlcgkIvGbXNb6HBAptAJk+oRv/bw2krv11/5dCHjOo8bndjdDQ
	 lOUN3uuB1sUGrPxpJo3ZcX/Ij089MQ/GIRHQQ4aroNeEc1K/8THGbWlG8x5lGowEuXhtD
	 SbfRbvmdECQH4RGtbdq69WpfmcWYirfnIgoti6N1pdL1cEZg7LiQzurH3StS4HFJpAMqJ
	 n/4Y5IKp5L0npVRKNdyJi0VFXliCVpIDFFt2ttngaSF1Rjm+k3eLfzp6OnFcC4XSKuRvN
	 7YPAiEGxhaD3aT+shE0WG8gdTfJp05ENyoIyKbWnVZq1ZCTsl6yImZjIZMaJQIwDIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="HnrWQV/k";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51B4606A335
	for <linux-fpga@vger.kernel.org>; Wed, 30 Dec 2026 08:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51B4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HnrWQV/k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=kvqBJ/ulRgj0qUNewYo2Y02sMv9atvmjM1DBZXTI0EM=;
	b=HnrWQV/kGV5QVAdL65QrTapRZktJCR0GFhKj+FzXI1OyqhOAKP0T1+lw/jbVfs
	Yf6HXEskgR8j/ze08MbPiR01i2CIfeVclivVCfzAoAZF33UM/SGoMqdEOWgE6ZRU
	W1AzqcCf2FNiX1Nvn10dFd/g/YgBoTKUkBJk7VWDMi3Lg=
From: Yao Zhang <zhangyaohao@163.com>
To: linux-fpga@vger.kernel.org
Cc: Michal Simek <michal.simek@amd.com>, Xu Yilun <yilun.xu@intel.com>,
 Tom Rix <trix@redhat.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject:
 [RFC PATCH] fpga_bridge: Drop the bridge from the list before putting it
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wCnA2xbvDRrWi56Sg--.64025S4
Message-Id:<6B34BC65.4E7127.00008@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kry7XrW3AFyrtw4kZFW3GFg_yoW8KF4DpF
	WY9345Jr1kXrWFga18AF1UXa4Yva9FkFWa9rWjkw1vvw10qa4UAr1kAr98ur15CFW8CF1U
	Jr15Jw18JFWUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jq9akUUUUU=
Date: Wed, 30 Dec 2026 16:10:13 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7gUwG2s0vGXFzgAA3N

fpga_bridges_put() drops the list's reference on every bridge and only
afterwards removes the bridge from the list:

    fpga_bridge_put(bridge);

    spin_lock_irqsave(&bridge_list_lock, flags);
    list_del(&bridge->node);
    spin_unlock_irqrestore(&bridge_list_lock, flags);

The list node lives inside struct fpga_bridge, and fpga_bridge_put() ends
in put_device() on the bridge device. The reference dropped here is the
one that of_fpga_bridge_get() obtained from class_find_device_by_of_node()
when the bridge was added to the list. It is the last reference whenever
the bridge has been unregistered in the meantime: fpga_bridge_unregister()
calls device_unregister(), which drops the registration reference and
leaves only the references of consumers. fpga_bridge_dev_release() then
frees the bridge with kfree(), and list_del() writes to the freed node
and to its neighbours' next/prev pointers.

The window needs fpga_bridge_unregister() of a bridge that another driver
still holds in its bridge list, e.g. a bridge driver being unbound (or
its module unloaded, for a bridge whose ops live elsewhere) while a
consumer that got the bridge through of_fpga_bridge_get_to_list() is
releasing it.

Found by inspection; I have no FPGA hardware and have not reproduced it.

Remove the bridge from the list under bridge_list_lock first, then drop
the reference. Nothing else changes.

Fixes: 21aeda950c5f ("fpga: add fpga bridge framework")

Signed-off-by: Yao Zhang <zhangyaohao@163.com>
---
 drivers/fpga/fpga-bridge.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/fpga/fpga-bridge.c b/drivers/fpga/fpga-bridge.c
index 8c275bd48a0d..6123e6b6d802 100644
--- a/drivers/fpga/fpga-bridge.c
+++ b/drivers/fpga/fpga-bridge.c
@@ -216,11 +216,15 @@ void fpga_bridges_put(struct list_head *bridge_list)
 	unsigned long flags;
 
 	list_for_each_entry_safe(bridge, next, bridge_list, node) {
-		fpga_bridge_put(bridge);
-
+		/*
+		 * The node lives inside the bridge and the last reference
+		 * frees it, so unlink it before the put.
+		 */
 		spin_lock_irqsave(&bridge_list_lock, flags);
 		list_del(&bridge->node);
 		spin_unlock_irqrestore(&bridge_list_lock, flags);
+
+		fpga_bridge_put(bridge);
 	}
 }
 EXPORT_SYMBOL_GPL(fpga_bridges_put);
-- 
2.47.3

