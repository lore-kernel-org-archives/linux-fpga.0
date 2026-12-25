Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174004;
	b=r/yYzlYxUtPtsybvIGSdFPKZQV88tPy1DeCwCPlRW6GeIgltXWI0FnMUamNiMqFaNg3W
	 NxXWAXdrX7EnIV+uo9SCbeaHXb61z1Wig20rVFfP1fejzBQ0LSq+qS5tcEFRk47xZjwTN
	 oHkJZMUh8J7r++9tHSsacjSoC5rE+7qOIO+0SprcODxXq8vBZ+PrdpInv031tlMP/XZzg
	 /kTaR03YF3ouuPGNvFlQ5/7kWnyVRiaCos84pIGczqDULo6h8f569FSWdZ5171RrJFsfE
	 qCrnuVWFH3RU/PC7phnSJJF3NRW1nbj9ztAS6eB5eEzkt3SBw7BENF/bdDrU4aisLoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174004;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AFqSjAaFEQeYq93JP5vvLy95cjxg5DgabdeqBjqucjs=;
	b=GIR31yhUP1X6zbmwh8Dxsq7C/3WWuv82BZsTbDVrGlXfeAuFd8KMsofrAcFyLuvLRbq4
	 1N+qJ+rdN7RKRI6bgilrLWVgjDLEhiX/9FK2TGvuAUZsDkkleQGXjEYNHsc7x3bi5tsdt
	 66PqcSibRSbnekJh/YNC2VFkLsHhkCkCuzORfuy4G9opqJTVHVDk8r9LEcYOUO3Tce9SD
	 sp3TZKSp1KjrLt91EKeeBRaVzdeBxKxvDqheO9hS5/rGCbDWfzt4kaUHRxAUfjkOMG+0H
	 XVQP4AtaXKacYs51/a/eX4XY8hl3IDmLZ71mh60J/xd1W8wULrLB/j1YBKAmDgkhLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5yaf+5U;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29125606A31A;
	Fri, 25 Dec 2026 04:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29125606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5yaf+5U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798174003; x=1829710003;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AFqSjAaFEQeYq93JP5vvLy95cjxg5DgabdeqBjqucjs=;
  b=b5yaf+5UEQbJzGs/mHEF40J0DUqT8zWO59hvjdnR16gqBWz2EZdWSUoE
   SrQhWmY35UpZuibm2rAmc7JJ46RuUUM0iQtDwwTzTkZ1gN4dQNzYudyK1
   qiNGqTBUblMrPGR48OwPEKq/5pHLJQeaT3fKRDYM8RCVdtXWvbk5hD/x3
   xb6jmRj/XqCYC826i0rVR8kV5ak2Pjv0vS/YN43W1aqL0Ucm2snvWVqNK
   egrdPx8FD5eCW3llxFnioC8EuH9FMa36rm3AZyRyJjM7OJKsG+xDQQRAV
   fRRW6tNGvYRBAMX/7hygHx+v0PAyxHILjYPMMdJZM6I4a4zL744UxlOwY
   Q==;
X-CSE-ConnectionGUID: GUMNb/UzRGqjgMXar01/ZQ==
X-CSE-MsgGUID: fbK2VxXGQ0CyRafjzps93Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7133015"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7133015"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 20:46:42 -0800
X-CSE-ConnectionGUID: G8yWxkGWS8W4tiSdhvupkw==
X-CSE-MsgGUID: DZoLmb3JRFST/Y/PYuJDSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="11247656"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa010.jf.intel.com with ESMTP; 24 Dec 2026 20:46:41 -0800
Date: Fri, 25 Dec 2026 12:32:33 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
Cc: Moritz Fischer <mdf@kernel.org>, Xu Yilun <yilun.xu@intel.com>,
	Tom Rix <trix@redhat.com>, Peter Colberg <peter.colberg@intel.com>,
	linux-fpga@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 1/2] fpga: dfl: sync device file operations with
 feature device removal
Message-ID: <ay3x4dYn7NhiT1De@yilunxu-OptiPlex-7050>
References: <20261130182132.56809-1-ionut.nechita@windriver.com>
 <20261130182132.56809-2-ionut.nechita@windriver.com>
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
In-Reply-To: <20261130182132.56809-2-ionut.nechita@windriver.com>

On Mon, Nov 30, 2026 at 08:21:31PM +0200, Ionut Nechita (Wind River) wrote:
> From: Ionut Nechita <ionut.nechita@windriver.com>
> 
> The device file of an FME or a port can stay open after its feature
> device is removed, for example when the card is removed for an FPGA
> image reload. The file operations keep using the feature device data,
> which is allocated with devm on the parent PCI device and freed when
> dfl-pci is unbound, so a later ioctl, mmap or release() accesses freed
> memory. Nothing orders the operations in progress against the removal
> either.
> 
> Add a rw_semaphore to the feature platform data, which an open file
> keeps alive, and hold it for read around the file operations. When the

I don't think this is a good idea. Try to make things simple, not to add
runtime overhead for an exit-time cornor case. The target is only to
make cdev file & pci driver lifecycle sync, no need to sync on every
file operation.

> cdev ops are unregistered, take it for write and mark them unregistered:
> operations in progress finish first, later ones fail with -ENODEV, and
> release() no longer touches the device.
> 
> The DMA map ioctl takes mmap_lock with the semaphore held, and mmap is
> called with mmap_lock held, so mmap only trylocks the semaphore.
> 
> Fixes: 39ea74e33edc ("fpga: dfl: factor out feature device data from platform device data")
> Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>
> ---
>  drivers/fpga/dfl-afu-main.c | 75 ++++++++++++++++++++++++-------
>  drivers/fpga/dfl-fme-main.c | 48 ++++++++++++++++----
>  drivers/fpga/dfl.c          | 88 ++++++++++++++++++++++++++++++++++++-
>  drivers/fpga/dfl.h          | 26 ++++++++---
>  4 files changed, 203 insertions(+), 34 deletions(-)
> 
> diff --git a/drivers/fpga/dfl-afu-main.c b/drivers/fpga/dfl-afu-main.c
> index 245468b7b9220..1caf60a19687c 100644
> --- a/drivers/fpga/dfl-afu-main.c
> +++ b/drivers/fpga/dfl-afu-main.c
> @@ -602,31 +602,40 @@ static struct dfl_feature_driver port_feature_drvs[] = {
>  
>  static int afu_open(struct inode *inode, struct file *filp)
>  {
> -	struct dfl_feature_dev_data *fdata = dfl_fpga_inode_to_feature_dev_data(inode);
> -	struct platform_device *fdev = fdata->dev;
> +	struct dfl_feature_platform_data *pdata = dfl_fpga_inode_to_pdata(inode);
> +	struct dfl_feature_dev_data *fdata;
>  	int ret;
>  
> +	fdata = dfl_fpga_dev_ops_enter(pdata);
> +	if (!fdata)
> +		return -ENODEV;
> +
>  	mutex_lock(&fdata->lock);
>  	ret = dfl_feature_dev_use_begin(fdata, filp->f_flags & O_EXCL);
>  	if (!ret) {
> -		dev_dbg(&fdev->dev, "Device File Opened %d Times\n",
> +		dev_dbg(&fdata->dev->dev, "Device File Opened %d Times\n",
>  			dfl_feature_dev_use_count(fdata));
> -		filp->private_data = fdev;
> +		filp->private_data = pdata;
>  	}
>  	mutex_unlock(&fdata->lock);
>  
> +	dfl_fpga_dev_ops_exit(pdata);
> +
>  	return ret;
>  }
>  
>  static int afu_release(struct inode *inode, struct file *filp)
>  {
> -	struct platform_device *pdev = filp->private_data;
> +	struct dfl_feature_platform_data *pdata = filp->private_data;
>  	struct dfl_feature_dev_data *fdata;
>  	struct dfl_feature *feature;
>  
> -	dev_dbg(&pdev->dev, "Device File Release\n");
> +	/* The device is gone, and so may be fdata. */
> +	fdata = dfl_fpga_dev_ops_enter(pdata);
> +	if (!fdata)
> +		return 0;
>  
> -	fdata = to_dfl_feature_dev_data(&pdev->dev);
> +	dev_dbg(&fdata->dev->dev, "Device File Release\n");
>  
>  	mutex_lock(&fdata->lock);
>  	dfl_feature_dev_use_end(fdata);
> @@ -640,6 +649,8 @@ static int afu_release(struct inode *inode, struct file *filp)
>  	}
>  	mutex_unlock(&fdata->lock);
>  
> +	dfl_fpga_dev_ops_exit(pdata);
> +
>  	return 0;
>  }
>  
> @@ -760,17 +771,15 @@ afu_ioctl_dma_unmap(struct dfl_feature_dev_data *fdata, void __user *arg)
>  	return afu_dma_unmap_region(fdata, unmap.iova);
>  }
>  
> -static long afu_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
> +static long __afu_ioctl(struct dfl_feature_dev_data *fdata, unsigned int cmd,
> +			unsigned long arg)
>  {
> -	struct platform_device *pdev = filp->private_data;
> -	struct dfl_feature_dev_data *fdata;
> +	struct platform_device *pdev = fdata->dev;
>  	struct dfl_feature *f;
>  	long ret;
>  
>  	dev_dbg(&pdev->dev, "%s cmd 0x%x\n", __func__, cmd);
>  
> -	fdata = to_dfl_feature_dev_data(&pdev->dev);
> -
>  	switch (cmd) {
>  	case DFL_FPGA_GET_API_VERSION:
>  		return DFL_FPGA_API_VERSION;
> @@ -802,17 +811,33 @@ static long afu_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
>  	return -EINVAL;
>  }
>  
> +static long afu_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
> +{
> +	struct dfl_feature_platform_data *pdata = filp->private_data;
> +	struct dfl_feature_dev_data *fdata;
> +	long ret;
> +
> +	fdata = dfl_fpga_dev_ops_enter(pdata);
> +	if (!fdata)
> +		return -ENODEV;
> +
> +	ret = __afu_ioctl(fdata, cmd, arg);
> +
> +	dfl_fpga_dev_ops_exit(pdata);
> +
> +	return ret;
> +}
> +
>  static const struct vm_operations_struct afu_vma_ops = {
>  #ifdef CONFIG_HAVE_IOREMAP_PROT
>  	.access = generic_access_phys,
>  #endif
>  };
>  
> -static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
> +static int __afu_mmap(struct dfl_feature_dev_data *fdata,
> +		      struct vm_area_struct *vma)
>  {
> -	struct platform_device *pdev = filp->private_data;
>  	u64 size = vma->vm_end - vma->vm_start;
> -	struct dfl_feature_dev_data *fdata;
>  	struct dfl_afu_mmio_region region;
>  	u64 offset;
>  	int ret;
> @@ -820,8 +845,6 @@ static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
>  	if (!(vma->vm_flags & VM_SHARED))
>  		return -EINVAL;
>  
> -	fdata = to_dfl_feature_dev_data(&pdev->dev);
> -
>  	offset = vma->vm_pgoff << PAGE_SHIFT;
>  	ret = afu_mmio_region_get_by_offset(fdata, offset, size, &region);
>  	if (ret)
> @@ -847,6 +870,24 @@ static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
>  			size, vma->vm_page_prot);
>  }
>  
> +static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
> +{
> +	struct dfl_feature_platform_data *pdata = filp->private_data;
> +	struct dfl_feature_dev_data *fdata;
> +	int ret;
> +
> +	/* mmap_lock is held, see dfl_fpga_dev_ops_tryenter() */
> +	fdata = dfl_fpga_dev_ops_tryenter(pdata);
> +	if (!fdata)
> +		return -ENODEV;
> +
> +	ret = __afu_mmap(fdata, vma);
> +
> +	dfl_fpga_dev_ops_exit(pdata);
> +
> +	return ret;
> +}
> +
>  static const struct file_operations afu_fops = {
>  	.owner = THIS_MODULE,
>  	.open = afu_open,
> diff --git a/drivers/fpga/dfl-fme-main.c b/drivers/fpga/dfl-fme-main.c
> index b5f22d97742e5..10473dd13bfc3 100644
> --- a/drivers/fpga/dfl-fme-main.c
> +++ b/drivers/fpga/dfl-fme-main.c
> @@ -604,29 +604,40 @@ static long fme_ioctl_check_extension(struct dfl_feature_dev_data *fdata,
>  
>  static int fme_open(struct inode *inode, struct file *filp)
>  {
> -	struct dfl_feature_dev_data *fdata = dfl_fpga_inode_to_feature_dev_data(inode);
> -	struct platform_device *fdev = fdata->dev;
> +	struct dfl_feature_platform_data *pdata = dfl_fpga_inode_to_pdata(inode);
> +	struct dfl_feature_dev_data *fdata;
>  	int ret;
>  
> +	fdata = dfl_fpga_dev_ops_enter(pdata);
> +	if (!fdata)
> +		return -ENODEV;
> +
>  	mutex_lock(&fdata->lock);
>  	ret = dfl_feature_dev_use_begin(fdata, filp->f_flags & O_EXCL);
>  	if (!ret) {
> -		dev_dbg(&fdev->dev, "Device File Opened %d Times\n",
> +		dev_dbg(&fdata->dev->dev, "Device File Opened %d Times\n",
>  			dfl_feature_dev_use_count(fdata));
> -		filp->private_data = fdata;
> +		filp->private_data = pdata;
>  	}
>  	mutex_unlock(&fdata->lock);
>  
> +	dfl_fpga_dev_ops_exit(pdata);
> +
>  	return ret;
>  }
>  
>  static int fme_release(struct inode *inode, struct file *filp)
>  {
> -	struct dfl_feature_dev_data *fdata = filp->private_data;
> -	struct platform_device *pdev = fdata->dev;
> +	struct dfl_feature_platform_data *pdata = filp->private_data;
> +	struct dfl_feature_dev_data *fdata;
>  	struct dfl_feature *feature;
>  
> -	dev_dbg(&pdev->dev, "Device File Release\n");
> +	/* The device is gone, and so may be fdata. */
> +	fdata = dfl_fpga_dev_ops_enter(pdata);
> +	if (!fdata)
> +		return 0;
> +
> +	dev_dbg(&fdata->dev->dev, "Device File Release\n");
>  
>  	mutex_lock(&fdata->lock);
>  	dfl_feature_dev_use_end(fdata);
> @@ -637,12 +648,14 @@ static int fme_release(struct inode *inode, struct file *filp)
>  						  feature->nr_irqs, NULL);
>  	mutex_unlock(&fdata->lock);
>  
> +	dfl_fpga_dev_ops_exit(pdata);
> +
>  	return 0;
>  }
>  
> -static long fme_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
> +static long __fme_ioctl(struct dfl_feature_dev_data *fdata, unsigned int cmd,
> +			unsigned long arg)
>  {
> -	struct dfl_feature_dev_data *fdata = filp->private_data;
>  	struct platform_device *pdev = fdata->dev;
>  	struct dfl_feature *f;
>  	long ret;
> @@ -673,6 +686,23 @@ static long fme_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
>  	return -EINVAL;
>  }
>  
> +static long fme_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
> +{
> +	struct dfl_feature_platform_data *pdata = filp->private_data;
> +	struct dfl_feature_dev_data *fdata;
> +	long ret;
> +
> +	fdata = dfl_fpga_dev_ops_enter(pdata);
> +	if (!fdata)
> +		return -ENODEV;
> +
> +	ret = __fme_ioctl(fdata, cmd, arg);
> +
> +	dfl_fpga_dev_ops_exit(pdata);
> +
> +	return ret;
> +}
> +
>  static int fme_dev_init(struct platform_device *pdev)
>  {
>  	struct dfl_feature_dev_data *fdata = to_dfl_feature_dev_data(&pdev->dev);
> diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
> index 6f5fa7b2fc54f..f1b7e22954c6c 100644
> --- a/drivers/fpga/dfl.c
> +++ b/drivers/fpga/dfl.c
> @@ -45,6 +45,17 @@ static const char *dfl_pdata_key_strings[DFL_ID_MAX] = {
>  	"dfl-port-pdata",
>  };
>  
> +/*
> + * An FME ioctl can release a port, which unregisters the port's cdev ops
> + * while the FME's ops_rwsem is held for read.
> + */
> +static struct lock_class_key dfl_ops_rwsem_keys[DFL_ID_MAX];
> +
> +static const char *dfl_ops_rwsem_key_strings[DFL_ID_MAX] = {
> +	"dfl-fme-ops",
> +	"dfl-port-ops",
> +};
> +
>  /**
>   * struct dfl_dev_info - dfl feature device information.
>   * @name: name string of the feature platform device.
> @@ -645,6 +656,10 @@ int dfl_fpga_dev_ops_register(struct platform_device *pdev,
>  {
>  	struct dfl_feature_platform_data *pdata = dev_get_platdata(&pdev->dev);
>  
> +	down_write(&pdata->ops_rwsem);
> +	pdata->ops_unregistered = false;
> +	up_write(&pdata->ops_rwsem);
> +
>  	cdev_init(&pdata->cdev, fops);
>  	pdata->cdev.owner = owner;
>  
> @@ -663,15 +678,80 @@ EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_register);
>  /**
>   * dfl_fpga_dev_ops_unregister - unregister cdev ops for feature dev
>   * @pdev: feature dev.
> + *
> + * The device file may still be open. Wait for the file operations in
> + * progress and make the later ones fail, so that none of them reaches
> + * the feature device once it is gone.
>   */
>  void dfl_fpga_dev_ops_unregister(struct platform_device *pdev)
>  {
>  	struct dfl_feature_platform_data *pdata = dev_get_platdata(&pdev->dev);
>  
>  	cdev_del(&pdata->cdev);
> +
> +	down_write(&pdata->ops_rwsem);
> +	pdata->ops_unregistered = true;
> +	up_write(&pdata->ops_rwsem);
>  }
>  EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_unregister);
>  
> +/**
> + * dfl_fpga_dev_ops_enter - begin a file operation on a feature device
> + * @pdata: platform data of the feature device.
> + *
> + * Keep the cdev ops from being unregistered until dfl_fpga_dev_ops_exit().
> + *
> + * Return: the feature device data, or NULL if the cdev ops have been
> + * unregistered. In that case the feature device data must not be used.
> + */
> +struct dfl_feature_dev_data *
> +dfl_fpga_dev_ops_enter(struct dfl_feature_platform_data *pdata)
> +{
> +	down_read(&pdata->ops_rwsem);
> +	if (pdata->ops_unregistered) {
> +		up_read(&pdata->ops_rwsem);
> +		return NULL;
> +	}
> +
> +	return pdata->fdata;
> +}
> +EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_enter);
> +
> +/**
> + * dfl_fpga_dev_ops_tryenter - dfl_fpga_dev_ops_enter() for mmap
> + * @pdata: platform data of the feature device.
> + *
> + * An ioctl can take mmap_lock with the ops held, e.g. to account pinned
> + * pages. With mmap_lock already held, do not wait behind an unregister
> + * that waits for that ioctl: fail if the cdev ops are being unregistered.
> + *
> + * Return: the feature device data, or NULL.
> + */
> +struct dfl_feature_dev_data *
> +dfl_fpga_dev_ops_tryenter(struct dfl_feature_platform_data *pdata)
> +{
> +	if (!down_read_trylock(&pdata->ops_rwsem))
> +		return NULL;
> +
> +	if (pdata->ops_unregistered) {
> +		up_read(&pdata->ops_rwsem);
> +		return NULL;
> +	}
> +
> +	return pdata->fdata;
> +}
> +EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_tryenter);
> +
> +/**
> + * dfl_fpga_dev_ops_exit - end a file operation on a feature device
> + * @pdata: platform data of the feature device.
> + */
> +void dfl_fpga_dev_ops_exit(struct dfl_feature_platform_data *pdata)
> +{
> +	up_read(&pdata->ops_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_exit);
> +
>  /**
>   * struct build_feature_devs_info - info collected during feature dev build.
>   *
> @@ -863,7 +943,7 @@ binfo_create_feature_dev_data(struct build_feature_devs_info *binfo)
>   */
>  static int feature_dev_register(struct dfl_feature_dev_data *fdata)
>  {
> -	struct dfl_feature_platform_data pdata = {};
> +	struct dfl_feature_platform_data pdata = {}, *ppdata;
>  	struct platform_device *fdev;
>  	struct dfl_feature *feature;
>  	int ret;
> @@ -890,6 +970,12 @@ static int feature_dev_register(struct dfl_feature_dev_data *fdata)
>  	if (ret)
>  		goto err_put_dev;
>  
> +	ppdata = dev_get_platdata(&fdev->dev);
> +	init_rwsem(&ppdata->ops_rwsem);
> +	lockdep_set_class_and_name(&ppdata->ops_rwsem,
> +				   &dfl_ops_rwsem_keys[fdata->type],
> +				   dfl_ops_rwsem_key_strings[fdata->type]);
> +
>  	ret = platform_device_add(fdev);
>  	if (ret)
>  		goto err_put_dev;
> diff --git a/drivers/fpga/dfl.h b/drivers/fpga/dfl.h
> index 9a65617bb8702..b8db43519f6d6 100644
> --- a/drivers/fpga/dfl.h
> +++ b/drivers/fpga/dfl.h
> @@ -24,6 +24,7 @@
>  #include <linux/iopoll.h>
>  #include <linux/io-64-nonatomic-lo-hi.h>
>  #include <linux/platform_device.h>
> +#include <linux/rwsem.h>
>  #include <linux/slab.h>
>  #include <linux/uuid.h>
>  #include <linux/fpga/fpga-region.h>
> @@ -345,10 +346,19 @@ struct dfl_feature_dev_data {
>   *
>   * @cdev: cdev of feature dev.
>   * @fdata: dfl enumeration data for the dfl feature device.
> + * @ops_rwsem: held for read by the file operations, for write when the cdev
> + *	       ops are unregistered.
> + * @ops_unregistered: set when the cdev ops are unregistered.
> + *
> + * The platform data lives as long as the feature device, which an open
> + * device file keeps alive. @fdata does not: it belongs to the parent device
> + * and may be freed once the feature device is removed.
>   */
>  struct dfl_feature_platform_data {
>  	struct cdev cdev;
>  	struct dfl_feature_dev_data *fdata;
> +	struct rw_semaphore ops_rwsem;
> +	bool ops_unregistered;
>  };
>  
>  static inline
> @@ -418,15 +428,17 @@ int dfl_fpga_dev_ops_register(struct platform_device *pdev,
>  			      const struct file_operations *fops,
>  			      struct module *owner);
>  void dfl_fpga_dev_ops_unregister(struct platform_device *pdev);
> +struct dfl_feature_dev_data *
> +dfl_fpga_dev_ops_enter(struct dfl_feature_platform_data *pdata);
> +struct dfl_feature_dev_data *
> +dfl_fpga_dev_ops_tryenter(struct dfl_feature_platform_data *pdata);
> +void dfl_fpga_dev_ops_exit(struct dfl_feature_platform_data *pdata);
>  
> -static inline struct dfl_feature_dev_data *
> -dfl_fpga_inode_to_feature_dev_data(struct inode *inode)
> +static inline struct dfl_feature_platform_data *
> +dfl_fpga_inode_to_pdata(struct inode *inode)
>  {
> -	struct dfl_feature_platform_data *pdata;
> -
> -	pdata = container_of(inode->i_cdev, struct dfl_feature_platform_data,
> -			     cdev);
> -	return pdata->fdata;
> +	return container_of(inode->i_cdev, struct dfl_feature_platform_data,
> +			    cdev);
>  }
>  
>  #define dfl_fpga_dev_for_each_feature(fdata, feature)			    \
> -- 
> 2.56.1
> 
