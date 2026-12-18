Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555450;
	b=mzyq10ArCrwfoY42eVmNcbwgQDs8g1pkaCvBERqvAADIkSNnEHY8/lezAJihrnXRPBia
	 xf8o1Yut7d9qqmULRKDaPKxhw7erJ9Xon2cpuRx62bcOKHmaxfjMhx7obl4+102sKkGgc
	 mKY7AMUYkD8F+nrmbvo0sU4EFNCnIov7GGcKkXJzIfwc1A0opxTlW3gwn9FtxWo7vR4tw
	 Hx4sj1xfQS+lyEmVQzHEsjXOrTTAf3+er3OlfdrWDpXIGIp+p+7zharEMwIuJYrN+Iv3B
	 2k8S468pswml9IXBt/VPJZvWSRQSqj6EHPd1vbBiD97zjLaj0LBzsN3G008vsorgm2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555450;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=88xEhdL6eKexApFS1pJz57gFiPiKZK6o/y8Dy+aEmPo=;
	b=td/ESNg3w9cTvewn4r5IdjCi6Hzp5ArxzHtOivQcyZmQkKaZ8NMY7pgif8TLwfQcDsFf
	 oH8Fzt44O40BfXUhgWVyEc0hkMKVl7jof4zLqJqytiJlU0zeBwITnH3ylGIzJuovqUbPv
	 +iVIIbY6F+VEaS3W4YnjpoNxNOGrHp3juHXAniMydvaBKquNYWpjLFsjl7IRcjyeSxsyQ
	 B/qrfTU8utRJhEJ1lecT3iL4OD1/vH9VGEB+1DuZ8fgCCrlZzTLjmMOUoULtxKVXu9PLd
	 iNZuMz67SRDYgYra24+ZhMQdiA8eewwfMi5W4sVtXBsuWIeO1uMf8OmJBVQivsDpJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvRuvzBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234D8606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvRuvzBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736031F00AC4;
	Fri, 18 Dec 2026 00:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555449;
	bh=88xEhdL6eKexApFS1pJz57gFiPiKZK6o/y8Dy+aEmPo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BvRuvzBBCtXzJh45+x30bXDyZAVYFLXV+MKkn/8o4Dxiity4WDzNo36X6NF2RhTj8
	 thpLWY3stZw7pKbwJfoeS99Ji0JnQmVimOR9wboLQLmLFytQRHGiJQXkopnv8g9KIg
	 ve52gJYtPqlH1jCBYnn5A3kUNEfvnENoSSCLdFOYkK46O5ejiBEbvhH2LZBYWAAcis
	 qfH/rWe/qlL1ILbwsjRdgGnI+0dg/s1VkZcY2T1Q2bTpEQV7+NJViCBsSWhPTlfhuj
	 E2Uok3JeZkr4HbqolCAHsqfk9MDQcVdaOyexaH6LQ3TAz5GuY4fy5ucaQ3D7qsoohT
	 5cqcnpZ8hUVGQ==
Subject: Re: [PATCH mptcp-next mptcp-net v5 09/12] mptcp: pm: restrict
 in-kernel worker actions to this PM
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:29 +0000
Message-ID: <179755544900.3145.11413829444887883729@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-9-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-9-df1a58dd66f9@kernel.org>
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

- [Low] After this patch, the code that sets the in-kernel PM worker bits
  and the code that clears them check different conditions.

--

mptcp: pm: restrict in-kernel worker actions to this PM

This commit makes mptcp_pm_worker() call __mptcp_pm_kernel_worker() only
when the msk's pm_type is not the userspace PM. The reasoning is that the
in-kernel PM worker actions are only ever scheduled by the in-kernel PM.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index da92e8add6898..a2597a101db11 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -1174,7 +1174,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
>  		pm->status &= ~BIT(MPTCP_PM_RM_ADDR_RECEIVED);
>  		mptcp_pm_rm_addr_recv(msk);
>  	}
> -	__mptcp_pm_kernel_worker(msk);
> +
> +	if (!mptcp_pm_is_userspace(msk))
> +		__mptcp_pm_kernel_worker(msk);

[Severity: Low]
After this change, the code that sets these status bits and the code that
clears them check different conditions. Is that intended?

The bits are set based only on work_pending, for example in
mptcp_pm_fully_established():

	if (READ_ONCE(pm->work_pending) &&
	    !(pm->status & BIT(MPTCP_PM_ALREADY_ESTABLISHED)))
		mptcp_pm_schedule_work(msk, MPTCP_PM_ESTABLISHED);

mptcp_pm_subflow_established() and mptcp_pm_add_addr_echoed() do the same
for MPTCP_PM_SUBFLOW_ESTABLISHED. work_pending is set by the init callback
of the selected pm->ops, i.e. mptcp_pm_kernel_init(). Only
__mptcp_pm_kernel_worker() clears these bits, and it is now gated on
pm->pm_type instead.

pm_type and ops are not selected from one snapshot in
mptcp_pm_data_reset():

	const char *pm_name = mptcp_get_path_manager(net);
	u8 pm_type = mptcp_get_pm_type(net);
	...
	WRITE_ONCE(pm->pm_type, pm_type);

	rcu_read_lock();
	mptcp_pm_ops_init(msk, pm_name);

The sysctl handlers also update the two pernet values with separate
stores:

- proc_pm_type() writes pm_type first, then calls
  mptcp_set_path_manager().
- proc_path_manager() copies the name first, then writes pm_type.

So a connection created during that window could get
pm_type == MPTCP_PM_TYPE_USERSPACE but ops == &mptcp_pm_kernel. If the
name lookup fails, mptcp_pm_ops_init() also falls back to
&mptcp_pm_kernel. In that case mptcp_pm_kernel_init() sets work_pending
to true when kernel endpoints are configured. That goes against its own
comment:

	/* pm->work_pending must be only be set to 'true' when
	 * pm->pm_type is set to MPTCP_PM_TYPE_KERNEL
	 */

and nothing enforces it.

In that state, could MPTCP_PM_ESTABLISHED and
MPTCP_PM_SUBFLOW_ESTABLISHED be set but never cleared until
mptcp_disconnect() resets msk->pm.status? If so, the early return here:

	if (!(pm->status & MPTCP_PM_WORK_MASK))
		return;

would never trigger. Every mptcp_worker() run would then take pm.lock
with nothing to do. This also contradicts the MPTCP_PM_WORK_MASK comment
in protocol.h: "Status bits below MPTCP_PM_ALREADY_ESTABLISHED need pm
worker actions".

The commit notes already mention the pm_type/path_manager mismatch.
Before this patch, though, the worker always cleared these bits.

Would it be more consistent to gate this on the same condition the
producers use, such as pm->ops == &mptcp_pm_kernel or work_pending? The
other option is to derive pm_type and ops from one consistent snapshot
in mptcp_pm_data_reset().

>  
>  	spin_unlock_bh(&msk->pm.lock);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
