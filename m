Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421738;
	b=AKcdz4EVhaqdLob6Qw8UQFPNSzBW5DTtfohxstlX5DWp5oRDvZvgOja72EHvWzPFez+1
	 4GqEg7VGj1XS8kaLVJUbnRJhWafgbgyVyjMpROEyQC/vdacbT1Wh5e2m8ZCIvNqMpfRYc
	 KQ9FWX74m8gTyKmfZEal0sSYEk47+TSzX4B7xmquzxDZufSdv1DcbP+r9/MqpquteW7Mx
	 ih/RSrz9jgL+x/WWBVXzgB3nr8L5oTqWovkzb1CEoZwGpnSY5hHBhcG93Ntsl+vbkleSP
	 OOzamY8HTpXB2aWuBc0xWEZCxAjOxpSwVL3wpjzLIltqPuSb5acEs7NqJoun1PzQ8dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
	b=qAuiJ/Tpa60Z+v5PS+RSnnI1LWkGXiFYsPAYLs93wQR3BFdYEXvVM9P6CBoicMyee+4z
	 nhmhHcwHBTsozaXoER+cXlnxvoPvJHfPWEnF1Rl+mZc12A7QJWiF2VXK9n4IGod8A/pVV
	 LQHhoesZt2YWm/oJcwpVS/pMq0j01c+PWHOyzTumTda4gsBE4Kl7U5ZQmUuevhX8pwUAy
	 zjK+ozw/8cQxv9DJ0LvtTGbGIdUZIRwC+O5dCsF1eflkFwC8qTSJLKavTpWo1EepUX6U7
	 nuAQBmvxN98VIF7gbdNpM/ufLJGIVPYJxx6tquESuLQKy9yDlYQeHJvo9YVTXGydtMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CEPkfQn2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D40606A32F
	for <linux-fpga@vger.kernel.org>; Fri,  4 Dec 2026 22:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D40606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CEPkfQn2
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1040962a91.3
        for <linux-fpga@vger.kernel.org>; Fri, 04 Dec 2026 14:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796421736; cv=none;
        d=google.com; s=arc-20260327;
        b=jhHmBJWb1Zv95ukDxX4bas5x4DAWHUOcQPaOANFKp3zhsaGFj8zLEOJlzeXDagb6+O
         aUUwyCI0w2vet3HYgpYkyQHW0k87Cuhc1oVfKvNKFdNrTkzqtsVEVRWjTRSfU7B7GNaZ
         njqqEECyGhBvkTgXRmWTdYDYRzfGCuHxR0B7vF1kT47fhmDmEARqQESNBCw0dSMjG7l6
         g/l/h0xk/kh3Mcslnh5qUtEsQVpuQ9mpcDYFYT1pJ50xG9YTfNOeScdEqlEtVZer5GI6
         0kQ1MBXiGisWi4Ap1UvLBi9qgRMYW692xH6o2sbRZEOX6anmGumGkR7O7D5HeyKt6lzt
         4YaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        fh=lFw9tLYH94jlxrkNiuhgVHVBk9LOsle7SeZWAEd3UHk=;
        b=guSzFt6h/GDBdJ2tCoKKwcY+Wd+9chJ7l4rEHiiGFgKD1YunZLzAybyZUtrzrUc5oh
         QLiClxpXc0qmWbnjeWeE0ZQ9c37eSMaoKACnQfewS88RsFMGo/v0apwG9RCp4j9u7JSg
         lCtLIPEz4cu/Xi49eZw5CKxebSumjxjz+UAdqeEFCt66Wp2FR1i7AIiPpgX8Dv5E9WyV
         PpulIuDekSInobLKLy+RjqoRWAYlVusO9eMGtQ7vWomdpeME76y+sGwGHQJRaPSJfVFt
         3b2Gm6ofDTsiA1/xnYkSJGQhmMj2KmOpL9yF4sgpBm6Xz1ELwIx1Idd3cxv2vl89BO+J
         vFfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796421736; x=1797026536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        b=CEPkfQn2I2loK03IaKjjEQNUp08zRBMjwEHaDxoyJP2TVulQ89nmdwJtzHTQCLjBmy
         2v/t36j35W7eP9H4grGZEgzEsC2CL7pT8FUvDMe+rL9VfpE8CepVsCQwDHPww6RecqZj
         swiGtV7JJOy0SB/hDxi2dazxZ2opQypRvra1/aJQCPzXJrANPm0lGvLBBQrKi6c9MKqK
         SfMkLvWfcTO08sdl7XYVdOxbCfLhz+k6cTIz3Df3etHJwkWy02j45rQ0586b1FIQTgHh
         3MKyDpI0GO8SZUyFLu37vcl7YBPVcjlT0cMnjR+H5L414GFWtV4QBu6dPcCrxB+TM1Vh
         I2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421736; x=1797026536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6G0R6sGjwpOZU6DnkQCPrhCQ9V2HLFCRYPM5+1bqTE=;
        b=G8ID/jzlYL6qSb5Y+GnqsfyvFrbC0hPvTmFd6ToGemIjz/7xvStv3NbO3/rp+nqAX8
         afY9R7lyAyvU0ZMNnKlPecmC86qOOuhL26fvpDNq4Tiultf3l8qiiO+z5vetX9bnX1C1
         2GoyAJN1URNFnkwec+6iSjmDzzhRdTqFvSnQ9/DoYbG8DN2V9OlDAsi0qYBhqCL49rMF
         J02arBNeIXYL4hMDqLobbNE041Cngse0X6pezbbcuuBG7xNsdx7L2qejnJ1gfBDWfKKf
         EWWwDXnIRtKAmKIBCgsP35UvQCyw6op9qK/dpLZsLjmnfB43DAH9VBKNojSTyZRl/Ow7
         5c+g==
X-Forwarded-Encrypted: i=1; AL+hErGLvFaNVTgWkJ1HuPa5Zn5cu5buwwFsVyqVOAWbp8MQFr50FLEwFz43qu5EqBJDM56Cs1iwcAayADbW@vger.kernel.org
X-Gm-Message-State: AB4q+uEMJKmWef9m/bddB1VFkikEQbj5czuUJu5kS4YLqtB7mIeBHYUW
	9QhwTxNwFw/mVMKcZA9teWvT6PlUuIXuXPXFAuEoFvclgxL56gx0twmIeWZKe87yP+mn30m3ohQ
	o5ljLPcEcXJZqKjJ8l0EBMB7ABg8MXp+ewpcAv8bf
X-Gm-Gg: AZFdTZeVSUwYERxIChRsFp0Kb+fuNJM2hBUUXu0e4Z3sP8QU1nS9HOQJEfw5RKKnGwd
	UEZGD4soNmLS3K+hsR0YVNcG3JRqgBd4xCLZkRDKizOE9nZGsjzKEuGqd7mXWsqRqJ9SFpl1nUr
	Ohl4BR3klOwfUeHn7KYHvZ/CvCVoWQw7vRiTZzq0B8NTXK5h3s9kc4+SKRloOnGtpgaKZ3Rf+vY
	wKsASj35rpSyF9wfIHjhj6sXcoUIAhwKkMCve9cpaDTBDB0UNG3gvhgjZwjY+lZRC7KE8bfwqN1
	etLSk3YSrBh5exgZEb9RGh5b6RdKttfc5xkZZlXc7ABHvseiM+vVaThucjw4cTn+4T0nYrYslL4
	1WTj+W1w1jlIjhZx7uLA5h50kGGSooRPAs/UgULrrbMMJ6xIPtFNRWfU98BI3ZoG8CLnVu107wV
	4C9v0iBGAtUlPjhw==
X-Received: by 2002:a17:90b:184d:b0:3ab:4f1:4f76 with SMTP id
 98e67ed59e1d1-3b5e06628dcmr3150368a91.24.1796421736081; Fri, 04 Dec 2026
 14:02:16 -0800 (PST)
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130230215.673652-1-xmei5@asu.edu> <axDkCNuqvEWC0uHH@yilunxu-OptiPlex-7050>
In-Reply-To: <axDkCNuqvEWC0uHH@yilunxu-OptiPlex-7050>
From: Xiang Mei <xmei5@asu.edu>
Date: Fri, 4 Dec 2026 15:02:05 -0700
X-Gm-Features: Aa3M54rEK-ccX4V0ecTUdnoBqYzxcF5JrQifRVrfYhDQTrIhzVqMwmbuTxWxj_U
Message-ID: <CAPpSM+QxxVeSp3jAb=uHZNdp-2-Ddb3Es=4n1=VZn_jAWfRhoA@mail.gmail.com>
Subject: Re: [PATCH v2] fpga: dfl: Fix NULL pointer dereference in dfl_fpga_feature_devs_enumerate()
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>, Moritz Fischer <mdf@kernel.org>, 
	linux-fpga@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yang Zi <2959243019@qq.com>, co+9f3b5ea84e1e6799@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:48=E2=80=AFPM Xu Yilun <yilun.xu@linux.intel.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 04:02:15PM -0700, Xiang Mei wrote:
> > From: Yang Zi <2959243019@qq.com>
> >
> > The build_info struct (binfo) is zeroed by devm_kzalloc(), but its
> > sub_features list head is not initialized there; INIT_LIST_HEAD() is on=
ly
> > called later inside parse_feature_fiu().  If parsing ends without ever
> > reaching parse_feature_fiu() (for example, when every feature header in
> > the list is an unsupported type), binfo->sub_features is still all-zero
>
> Have you hit the issue on any real device, or do you know which device
> has the all-unsupported feature header?
>
Thanks for your review!

I don't have DFL hardware, so no real device. I reproduced it in QEMU
with a stock -device ivshmem-plain bound to dfl-pci via
/sys/bus/pci/drivers/dfl-pci/new_id.

The all-unsupported header was a bad example - it's not the case I hit.
The real issue is that build_info_free() runs on both exits of
dfl_fpga_feature_devs_enumerate(), but the only INIT_LIST_HEAD() for
binfo->sub_features is inside parse_feature_fiu(). Any return from
parse_feature_list() before that point leaves build_info_free() walking
a {NULL, NULL} head.

What I hit is just a DFL region too small to contain a feature:
parse_feature_list() returns -EINVAL, then build_info_free() at
dfl.c:1608 dereferences NULL.

  RIP: 0010:build_info_free (drivers/fpga/dfl.c:950)
  RBX: 0000000000000000   <- binfo->sub_features.next
   dfl_fpga_feature_devs_enumerate (drivers/fpga/dfl.c:1608)
   cci_pci_probe (drivers/fpga/dfl-pci.c:337)
   new_id_store / vfs_write / do_syscall_64

I left Yang Zi's wording as he wrote it. I'll send a v3 with the
confirmed case instead if you prefer.

Xiang

> > instead of a valid empty list head.
> >
> > build_info_free() then runs list_for_each_entry_safe() over that list,
> > which reads head->next =3D=3D NULL and dereferences a NULL pointer.
> >
> > KASAN report:
> >
> >     BUG: KASAN: null-ptr-deref in build_info_free drivers/fpga/dfl.c:95=
0 [inline]
> >     BUG: KASAN: null-ptr-deref in dfl_fpga_feature_devs_enumerate+0x59b=
a/0x60d0 drivers/fpga/dfl.c:1611
> >     Read of size 8 at addr 0000000000000000 by task syz.0.2/1096
> >
> > Initialize binfo->sub_features right after allocating binfo so that
> > build_info_free() and the other sub_features consumers always see a val=
id
> > list head.
> >
> > Fixes: 59c265babab6 ("fpga: dfl: store platform device id in feature de=
vice data")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yang Zi <2959243019@qq.com>
> > Reported-by: co+9f3b5ea84e1e6799@bugs.sh
> > Tested-by: Xiang Mei <xmei5@asu.edu>
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
> > ---
> > v2 (resent by Xiang Mei on Yang Zi's behalf):
> >  - Fix the whitespace-damaged diff of v1 so it applies; code unchanged.
> >  - Add Fixes: and Cc: stable.
> >  I hit the same bug independently and reproduced it in QEMU (ivshmem-pl=
ain
> >  bound to dfl-pci via new_id); this patch fixes it.
> > v1: https://lore.kernel.org/all/tencent_EFA15EDE0B67CF3347A9EFD9A05E6A6=
20D08@qq.com/
> >
> >  drivers/fpga/dfl.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
> > index 6f5fa7b2fc54..700540ffd31e 100644
> > --- a/drivers/fpga/dfl.c
> > +++ b/drivers/fpga/dfl.c
> > @@ -1589,6 +1589,8 @@ dfl_fpga_feature_devs_enumerate(struct dfl_fpga_e=
num_info *info)
> >               goto unregister_region_exit;
> >       }
> >
> > +     INIT_LIST_HEAD(&binfo->sub_features);
> > +
> >       binfo->type =3D DFL_ID_MAX;
> >       binfo->dev =3D info->dev;
> >       binfo->cdev =3D cdev;
> > --
> > 2.43.0
> >
> >
