Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355467;
	b=U0lSfGk+8qD+D7Uyeseati6JEVmDGHI6z/i7SPYK95rWOgSnSgExO9KyM1g402O8wu7y
	 KLSNTj/o1+VsUHkTQJNHtl1CqGuL4G9G4dSl2lyRaWvFkg5WBP6PJ7sFFbmLaXQrVkUFu
	 CgYRLZ3lqP7BcpmsiH7jaA/qUcaS2P/H4hlfeqNfaG8MjGSlCzmFI3yE4Wz7rnyCZgT4P
	 DX13SYuyAAPLFqVnsUxEXxYtMFsZOGqopwrgKeE4qgv5P48so/ZTPpgv6EdUUJEmSk2Oi
	 U4GxWv9dUx0drhnu6g6RijFATGSlsurwKM7SNqr80KhtKpFkMnK8Tnn6NqNYdgLVuMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355467;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ME18NR/lYf8w9qX9NSbaYaM7uVt/Cxe0QhdaOPm83BU=;
	b=QPocR50nnJRVsh2jShU7TPLMgcpULW2WDdzqEnIi3+pvcJd9vpUiddGkVk2zRCzkf3YS
	 3k1cwIw/Wt3gePuGN7nswkWYtIStRgJyRAvYRwbU/boxUsy6U8Tuts+sQulXE3XZbZRIc
	 3IEwZEJEw6tMz3pqp2pZhcbDKa0hhFB7cBisPFWB/Cdu+dT+PmZW1SJz2LEbdmykp8CIt
	 tUPSgqYB1d97gLqaeFLe+rFeecFrmvHLrHzuCANnw9QSNtvletHZEcAhdiRnI+8zbxzU9
	 fqSOFMtno2RCWXQh0141csIsHGi3DtgBCVZRT4xDVqjhYvZ0LY+Em2OAKnyl+xXFA1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b0I/4Ff4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E53606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0I/4Ff4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 557321F000E8;
	Sun, 27 Dec 2026 07:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355466;
	bh=ME18NR/lYf8w9qX9NSbaYaM7uVt/Cxe0QhdaOPm83BU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b0I/4Ff4m7MeZQj1Utog8oYMAfI5wHR9jpic/XPdv7jJ/anoiGb1F06wnlQvvTPCf
	 ibwiIosngCjcevAQ4/sHvH55dojN/C1c/SOKPGqfRCGi1UpawmiXjbYdk0Q5sWlYum
	 fKGj2Yg3gxFhhi3btee+BHEePFw/ns5xM+dci2mYXaWM77WgZz7XMl/c4Q+ExBgh5R
	 qso+OPDww9DMvc5tUldv1d55oCNuWeQHOVGmcwqN6nD84AsRFmT317lxTvomh/S0kT
	 UQX2zZ1cU3aCJpcRgDFvCwnhneXTl4kz1JckwwpvNg8V85uP3af+MsaxQnDR4hJ8XD
	 gNDz24P5XHtlg==
Subject: Re: [PATCH mptcp-net v3 15/19] mptcp: pm: tolerate extra_subflows
 reset on disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:05 +0000
Message-ID: <179835546592.3131.11681749623968912204@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-15-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-15-1a7bf2a84b41@kernel.org>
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

- [Low] The net/mptcp/pm_userspace.c hunk moves lock_sock() above
  'msk->pm.extra_subflows++' in mptcp_pm_nl_subflow_create_doit().

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() increments the u8 pm.extra_subflows…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_data_reset() clears pm->extra_subflows, with the rest of the…
- [Medium] This problem wasn't introduced by this patch, but
  extra_subflows can still become unbalanced if the msk is disconnected…
- [Medium] This problem wasn't introduced by this patch, but when
  __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit()…
- [Medium] This problem wasn't introduced by this patch, but in
  mptcp_pm_nl_subflow_create_doit() the msk lookup and…

--

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on the extra_subflows
decrement sites with a clamp and a rate-limited pr_warn(), because a
disconnect can reset the counter while a subflow is still being accounted.
It also takes the msk socket lock before accounting a subflow created via
Netlink with the userspace PM.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> Via Netlink, take the msk socket lock before accounting the subflow: the
> counter is then also correct if the socket is reconnected in between.

[ ... ]

> Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")

[Severity: Low]
This isn't a bug in the code, but should there be a second Fixes tag for the
lock_sock() move in mptcp_pm_nl_subflow_create_doit()
(net/mptcp/pm_userspace.c)?

The increment-then-lock_sock() order was there before the guards. It came
from commit 39532fa9ab3a88 ("mptcp: pm: fix extra_subflows underflow on
userspace PM subflow creation").

If a stable tree has 39532fa9ab3a88 but not the guards, it would not be
flagged as needing this reorder. There, a Netlink subflow creation racing
with an AF_UNSPEC disconnect would silently wrap the u8 counter from 0 to
255.

Would it make sense to add the following tag, or to split this hunk into its
own patch with it?

Fixes: 39532fa9ab3a88 ("mptcp: pm: fix extra_subflows underflow on userspace PM subflow creation")

[ ... ]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..597261238d673 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -426,11 +426,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	local.flags = entry.flags;
>  	local.ifindex = entry.ifindex;
>  
> +	lock_sock(sk);
> +

[Severity: Medium]
This is a pre-existing issue, but can the socket be disconnected and
reconnected between the address append and this lock_sock()?

In mptcp_pm_nl_subflow_create_doit(), both the msk lookup and the append are
still done before the lock is taken:

	msk = mptcp_userspace_pm_get_sock(info);
	...
	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
	...
	lock_sock(sk);

If mptcp_disconnect() runs in that window, mptcp_pm_destroy() frees the
local address entry and mptcp_pm_data_reset() clears local_addr_used.

If the socket is then reconnected and fully established before the lock is
taken, would the subflow be created on the new connection without its
address entry?

The next patch in this series, "mptcp: pm: userspace: cap extra_subflows on
Netlink subflow creation", moves the append under the socket lock and fixes
this part.

The token and userspace PM type checks in mptcp_userspace_pm_get_sock() are
still done before the lock. Should they be repeated once it is held?

>  	spin_lock_bh(&msk->pm.lock);
>  	msk->pm.extra_subflows++;

[Severity: Medium]
This isn't a bug introduced by this patch, but can this increment in
mptcp_pm_nl_subflow_create_doit() wrap the u8 extra_subflows counter?

Each MPTCP_PM_CMD_SUBFLOW_CREATE request increments it without looking at
MPTCP_PM_MAX_EXTRA_SUBFLOWS, so it is back to 0 after 256 outstanding
subflows. The MP_JOIN path does check the limit:

net/mptcp/pm.c:mptcp_pm_allow_new_subflow() {
	...
	ret = pm->extra_subflows < MPTCP_PM_MAX_EXTRA_SUBFLOWS;
	if (ret)
		pm->extra_subflows++;
	...
}

After a wrap, that check passes again for incoming MP_JOINs, and
mptcpi_extra_subflows and mptcpi_subflows_total are wrong.

Closing a live subflow could then also reach the new "extra_subflows
underflow" messages without any disconnect race.

The next patch in this series, "mptcp: pm: userspace: cap extra_subflows on
Netlink subflow creation", fixes this.

>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	lock_sock(sk);
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
>  	release_sock(sk);
>  

[Severity: Medium]
This is a pre-existing issue, but what happens to a reused local address
entry when __mptcp_subflow_connect() fails here?

The error path just below in mptcp_pm_nl_subflow_create_doit() always
deletes the entry:

	if (err) {
		...
		mptcp_userspace_pm_delete_local_addr(msk, &entry);
		...
	}

But mptcp_userspace_pm_append_new_local_addr() may have only matched an
existing entry, without adding one or taking a reference:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

If a first request created a live subflow, and a second one from the same
local address and ID fails to connect, for example to an unreachable remote,
does this remove the entry still needed by the first subflow?

A TODO in mptcp_userspace_pm_delete_local_addr() already mentions that a
refcount is needed. The next patch in this series, "mptcp: pm: userspace:
cap extra_subflows on Netlink subflow creation", describes this as a
pre-existing issue to be addressed separately.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 289a9235533f4..9b0abbc6ad4ce 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1295,8 +1295,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
>  /* called under PM lock */
>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  {
> -	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
> +	if (unlikely(msk->pm.extra_subflows == 0)) {
> +		/* the counters might have been reset by a disconnect */
> +		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
> +			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
> +					    msk);

[Severity: Medium]
This isn't a bug introduced by this patch, but can extra_subflows still
become unbalanced if the msk is disconnected and then reconnected while an
MP_JOIN is being refused?

The TCP_CLOSE test in __mptcp_pm_close_subflow() only looks at the state at
decrement time:

mptcp_finish_join()
  mptcp_pm_allow_new_subflow()     extra_subflows++

    [ other CPU: mptcp_disconnect() resets the counter, then the
      application reconnects the msk ]

  mptcp_pm_close_subflow()         state is no longer TCP_CLOSE

If the counter is 0 at that point, a spurious "extra_subflows underflow"
message is logged. If it is not 0, would this remove the count of a subflow
that belongs to the new connection?

The notes below the commit message already mention this case, and describe it
as theoretical and without real impact.

> +		return;
> +	}
> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&

[Severity: Medium]
This is a pre-existing issue, but can this decrement in
__mptcp_pm_close_subflow() race with the reset done on disconnect?

mptcp_pm_data_reset() in net/mptcp/pm.c clears the counter with a plain
memset(), without taking pm->lock:

	memset(&pm->reset, 0, sizeof(pm->reset));

An MP_JOIN in mptcp_finish_join() only holds pm->lock when changing the
counter, not the msk socket lock, so the two can interleave:

CPU0                                CPU1 (softirq)
mptcp_disconnect()                  mptcp_finish_join()
                                      mptcp_pm_close_subflow()
                                        load extra_subflows (3)
  mptcp_pm_data_reset()
    memset() writes 0
                                        store extra_subflows (2)

Would the reset then be lost, leaving a stale count on the disconnected msk?
This can be more than an off-by-one, as the full previous count can be
involved. The increment in mptcp_pm_allow_new_subflow() looks exposed to the
same problem.

If the compiler re-reads the field after the new "== 0" check, could the
memset() also land in between, and the u8 still wrap to 255?

The notes below the commit message say the unlocked reset is not new, and is
handled by a patch for mptcp-next: "mptcp: pm: take pm->lock in
mptcp_pm_data_reset()".

>  	    mptcp_pm_is_kernel(msk))
>  		WRITE_ONCE(msk->pm.accept_subflow, true);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
