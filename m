Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104676;
	b=iiZo8fo8JP7m7g9m0MkIXUIvoxhiWUrzzLJQjhc5kL3gMokd/wxHiWh/HsYDk7fcIxME
	 LnXaSAqGt26o51umvPURArC1fJcmc6gG5+b6/reZ947yYiYdox5ZkhSNb+rv1sFbosgUh
	 RIwes1xGXMbgetfCuf2c5JaSALrFK3No66JTQsZJ8XJYQb6qc4k+rMdxTPcKZodD3smrZ
	 /t3Or6cp3is0wMq7tLuuurydpL3HhrGUWcpg1gOE9eB5WpxTTkBmH1ubbjYrJUYK9hj6n
	 8Bgm0hEZveCX8alJYcWs2Cs+LnTTmW5Bj3n66Awgk61WsQbJMgnsLqNLspGNqxFhUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104676;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tA1TUuWZsGJrtXKkJPaEV/j6s3AAmeDH5LT64GUkuYY=;
	b=Y2k87eq6/OFxG6ti/UcrcPipchpdkPmngWxW5euF0Oz4+1vCmMnRPT2y5idJfYt+K4zP
	 lKBvaJvzptUgkj1ErBTLZlz6dtPHLTXh8HBY30FcAzwHHHwtVlavpWogLvQ4c8S9+0+R+
	 uYfqYN5AAJOSzf4UXYVgLZadKt3wBPUMB/g5lRAdfNkCMFyQz5gjaHDuvDs/rHFNsvFjU
	 R/0uKcuWWJxjJPg5dxjtM76YLEQ8DmBHEYO65ZJihra8bUFVrVkfGkDQ3nwioxYMCQq7E
	 xvbyabte8j3ary941DyztLHv6C8efvrHdqc7i9EDZkNs8c+ZoNqjCLz328N6s3IwNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuhC0X4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36636606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuhC0X4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5D5E1F000DC;
	Thu, 24 Dec 2026 09:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104676;
	bh=tA1TUuWZsGJrtXKkJPaEV/j6s3AAmeDH5LT64GUkuYY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AuhC0X4GGDFZjx8YB9H2C0UL+ySjjUXxs3IqVdhdvT+q85aM80XGaH+dBMvfN0V/9
	 O7qE5eLVy2B5sPlUFfZYhrDcqgkm/aZ0Gu2u01XC/1XU9/LkCcUDYS2gC0OUYUM7mI
	 x6nOS1Shjrh6Ff3sGN8Sg8RBj5wMBRuGoOLSamlo+bu1D8XJFpCRA7DNwRe327BJBu
	 3BXMoaJgjoGo6VnkY1xYg++YEXjPHzG6Hv2cG6WDlFNKsNL3yt7iprrdAb1dtMm+C1
	 e/NYRPRdhUXcsEFjWdfnDa/xu8C131PVvwO8Dilzz9PCeJrVq1XMeaJLBQ7FVmlI9z
	 KvnlY+NV42vHg==
Subject: Re: [PATCH mptcp-next mptcp-net v8 13/16] mptcp: pm: restrict
 in-kernel worker actions to this PM
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:15 +0000
Message-ID: <179810467545.3131.704166507357577748@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-13-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-13-4fe2ae8655ec@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In mptcp_pm_worker() (net/mptcp/pm.c:1179-1180), the new `if
  (!mptcp_pm_is_userspace(msk))` check skips __mptcp_pm_kernel_worker(),…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  mptcp_pm_worker() (net/mptcp/pm.c:1164) reads pm->status with a plain…

--

mptcp: pm: restrict in-kernel worker actions to this PM

This commit makes mptcp_pm_worker() call __mptcp_pm_kernel_worker() only when
the socket is not using the userspace PM. The commit message explains that
these worker actions are only scheduled by the in-kernel PM.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index d94421739f568..41d2a4ab4708a 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -1175,7 +1175,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
>  		pm->status &= ~BIT(MPTCP_PM_RM_ADDR_RECEIVED);
>  		mptcp_pm_rm_addr_recv(msk);
>  	}
> -	__mptcp_pm_kernel_worker(msk);
> +
> +	if (!mptcp_pm_is_userspace(msk))
> +		__mptcp_pm_kernel_worker(msk);

[Severity: Low]
Can this check in mptcp_pm_worker() leave MPTCP_PM_ESTABLISHED or
MPTCP_PM_SUBFLOW_ESTABLISHED set and never served, if a socket records
pm_type == MPTCP_PM_TYPE_USERSPACE but gets the in-kernel PM ops?

mptcp_pm_data_reset() in net/mptcp/pm.c reads the PM type separately from the
live PM name string, and proc_path_manager() in net/mptcp/ctrl.c updates the
name before the type. A switch from userspace to kernel could then give:

CPU0
proc_path_manager()
    mptcp_set_path_manager(*path_manager, pm_name);  /* "kernel" */

CPU1
mptcp_pm_data_reset()
    u8 pm_type = mptcp_get_pm_type(net);             /* still userspace */
    mptcp_pm_ops_init(msk, pm_name);                 /* finds "kernel" */

CPU0
    WRITE_ONCE(pernet->pm_type, pm_type);

mptcp_pm_kernel_init() then sets work_pending from the endpoint configuration
without looking at pm_type. mptcp_pm_fully_established(),
mptcp_pm_subflow_established() and mptcp_pm_add_addr_echoed() only look at
work_pending, not at the PM type, before scheduling the work.

The notes below the --- line list this mismatch as not handled, and say that
the worker would then only take the PM lock for nothing. That does happen,
because the stale bits defeat the MPTCP_PM_WORK_MASK early return.

It looks like the queued establishment actions are also skipped for that
connection, so the in-kernel PM would not create subflows or announce
addresses, and the bits stay set until the socket is reset or destroyed. This
needs a privileged sysctl write racing with the socket initialization.

Is that also the expected result for such a connection? If not, could
mptcp_pm_data_reset() derive the type and the ops from a single read, or
could mptcp_pm_kernel_init() check pm_type before setting work_pending?

>  
>  	spin_unlock_bh(&msk->pm.lock);
>  }

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but is the
unlocked read of pm->status at the top of mptcp_pm_worker() in net/mptcp/pm.c
an unmarked data race?

	if (!(pm->status & MPTCP_PM_WORK_MASK))
		return;

	spin_lock_bh(&msk->pm.lock);

An incoming ADD_ADDR can modify the same field at the same time:

mptcp_pm_add_addr_received()
    spin_lock_bh(&pm->lock);
    mptcp_pm_schedule_work(msk, MPTCP_PM_ADD_ADDR_RECEIVED)
        msk->pm.status |= BIT(new_status);

That path holds pm->lock, but it does not need to own the msk socket lock
held by the worker, so the two sides share no lock.

No event seems to be lost: the bit is set before mptcp_schedule_work() is
called, and each bit is tested again under pm->lock. The visible effect would
be at most a KCSAN report.

Would it make sense to use READ_ONCE() for this check, with WRITE_ONCE() for
the updates done under pm->lock?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
