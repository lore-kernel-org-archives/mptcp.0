Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634733;
	b=Rx5ATsWFm9DO7t+mA3MXGwouB6jVBFxxFpcycbKmttusH9k6s2OCj2NRc0FxTHHuQtfd
	 K97PuoKPynkCZJPqslkN56ACtELNCSbyrL8nlvCEjh/J1aoCWyzWzRkAn9qY+U5ETqSa3
	 ufRssBVsAS1bKbEv5XHwSyrTNVB+Axt5gjNNL/BplxnftWTmmlFx76bTqfjDC65hCdp01
	 WNrkX3cG5DNcA/7iwzqbdjL8rRHroMbNZD/YA0eLJ56XUaWVU8VB/LlyoyJWOmurgP4G7
	 2ZBUYXgxzMWhcp4f/kQeXLbQMG7fRrqLRlbRcmU7i2wXv7G2idLoJjihCL9nqi6Wsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634733;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OlJk7yv8dtUyySmE297lFUtc1DWcHDMfpaOZXzXSymk=;
	b=pVEr5QakkXCKTqgJweKa7VhHfZkEzzoiWPVoTWhSxWS4ROQE/WkR4vkouP7l0FCU70/V
	 6RaDqHDDvmafjltdo50i4iD4DNDcrZaw7tE3PV38E1+ojlHBee7/nxwZPVWcUtqZd8OaT
	 JGSs3YmqM3nFJIaY4Rde4GjgfHU7VbQfD3M/euh0hZH514V5pLKpPvrH+pfabO0XRqOd6
	 2+2Fjfkdv8nTDM6NQ/+w/KUVUIPAGTwh4BHdQutHAnsEtTXHHmCj9JEQAqK4DSiM1ebB4
	 Ul0HqYVXHndieksU5flQCO1XfdJOCEE2Wf5ERRB/6MqmIpG7xFbLmWBB80HQf19J8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfmnlsIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E673606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfmnlsIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F401F000D9;
	Wed, 30 Dec 2026 12:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634733;
	bh=OlJk7yv8dtUyySmE297lFUtc1DWcHDMfpaOZXzXSymk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UfmnlsIKicNHpUChazl9UXO7hnC+pNlEfsMZfn5qru4scPVcNkhC4SLIovtGo4K43
	 jmEYE0D5JPVLD4aoYHs058xatPm4rZM7FGCpHHYNi1PxbXjYTvaYnbGyCFva6x5EFI
	 wNegIaFp//bdd6sLHJfSJGEX8p8IXMAMD2Ln6fPkrH8X1Ux0Bfg3ff+u6LYg7qbCiL
	 nr/e9Bgq1EnsK1a1eaEt4/73mFIg/3/SVNfxKTpGn2eMlyqcUAeyhXnXxFPT8wxiJm
	 ygFQcDMBm1AR4itHTCEheZCmdv2KnN6hvexDng8va/EdvfCTCu8vH+S85yrAYYSvyM
	 aXtGLz36VljzA==
Subject: Re: [PATCH mptcp-net v4 15/19] mptcp: pm: tolerate extra_subflows
 reset on disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 12:45:32 +0000
Message-ID: <179863473268.3131.13256694236199019519@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-15-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-15-de3bfa0879d9@kernel.org>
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

- [Low] The Fixes: tag does not cover all of what this patch repairs.
- [Low] mptcp: __mptcp_pm_close_subflow() TCP_CLOSE guard bypassed on
  reconnect/listen

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() increments the u8 counter…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_data_reset() clears pm->extra_subflows with a plain memset()…
- [Medium] This problem wasn't introduced by this patch, but the
  accounting of an MP_JOIN is not tied to a given connection.
- [Medium] This problem wasn't introduced by this patch, but a failed
  MPTCP_PM_CMD_SUBFLOW_CREATE can remove a local address entry that the…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() looks up the token, checks the PM…

--

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on the extra_subflows
decrements with a clamp and a rate-limited message, which is skipped when the
msk is in TCP_CLOSE. It also takes the msk socket lock before accounting a
subflow created via Netlink, and uses mptcp_pm_close_subflow() with the
userspace PM.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> Via Netlink, take the msk socket lock before accounting the subflow: the
> counter is then also correct if the socket is reconnected in between.

[ ... ]

> Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")

[Severity: Low]
This isn't a bug in the code, but does this Fixes: tag cover everything the
patch repairs?

The guard handling in __mptcp_pm_close_subflow() depends on e99c1ca89071. The
lock_sock() move in mptcp_pm_nl_subflow_create_doit() instead corrects an
ordering introduced by an older commit:

  39532fa9ab3a ("mptcp: pm: fix extra_subflows underflow on userspace PM
  subflow creation")

That older commit carries Fixes: 77e4b94a3de6, so it can be in stable trees
which do not have e99c1ca89071. Those trees have the same Netlink vs
disconnect race, but without a guard:

  mptcp_pm_nl_subflow_create_doit()
      msk->pm.extra_subflows++;        /* msk socket lock not held */

  mptcp_disconnect()
      mptcp_pm_data_reset()            /* extra_subflows = 0 */

  __mptcp_subflow_connect()            /* fails, not fully established */
      mptcp_pm_close_subflow()         /* 0 -> 255 */

Would it make sense to add a Fixes: tag for 39532fa9ab3a, to split out the
lock reordering, or to add a note for the backports?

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
This is a pre-existing issue, not introduced by this patch, but should the
token and the PM type be checked again once lock_sock() is held in
mptcp_pm_nl_subflow_create_doit()?

The token lookup, the PM type check and the insertion of the local address
are all done before taking the lock:

  mptcp_pm_nl_subflow_create_doit()
      mptcp_userspace_pm_get_sock()
          mptcp_token_get_sock()
          mptcp_pm_is_userspace()
      mptcp_userspace_pm_append_new_local_addr()
      lock_sock(sk);

If the socket is disconnected and reconnected before lock_sock() is acquired,
mptcp_token_destroy() clears the token, mptcp_pm_destroy() frees the
userspace address list, and mptcp_pm_data_reset() selects the PM type again.

__mptcp_subflow_connect() then only checks mptcp_is_fully_established(),
which can be true for the new connection.

Can a subflow requested for the old token then be created on the new
connection, possibly with the in-kernel PM and without a matching local
address entry?

The next patch in the series, "mptcp: pm: userspace: cap extra_subflows on
Netlink subflow creation", moves the address insertion and its rollback under
the socket lock, but the token and the PM type are still not re-checked at
the end of the series.

>  	spin_lock_bh(&msk->pm.lock);
>  	msk->pm.extra_subflows++;

[Severity: Medium]
This isn't a bug introduced by this patch, but can this increment in
mptcp_pm_nl_subflow_create_doit() wrap extra_subflows?

The counter is a u8, and MPTCP_PM_MAX_EXTRA_SUBFLOWS is not checked here,
while mptcp_pm_allow_new_subflow() does check it for an MP_JOIN with the
userspace PM:

	ret = pm->extra_subflows < MPTCP_PM_MAX_EXTRA_SUBFLOWS;
	if (ret)
		pm->extra_subflows++;

A caller with CAP_NET_ADMIN in the user namespace owning the netns can repeat
MPTCP_PM_CMD_SUBFLOW_CREATE until 256 extra subflows are accounted on one
connection, which brings the counter back to 0.

After that, mptcpi_subflows_total is wrong, the MP_JOIN cap is bypassed, and
later closes reach the extra_subflows == 0 branch in
__mptcp_pm_close_subflow() on a live socket.

This is fixed by the next patch in the series, "mptcp: pm: userspace: cap
extra_subflows on Netlink subflow creation".

>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	lock_sock(sk);
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
>  	release_sock(sk);
>  

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can a failed
__mptcp_subflow_connect() here remove a local address entry that this request
did not add?

The error path just below in mptcp_pm_nl_subflow_create_doit() always deletes
the entry:

	if (err) {
		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

		spin_lock_bh(&msk->pm.lock);
		mptcp_userspace_pm_delete_local_addr(msk, &entry);
		spin_unlock_bh(&msk->pm.lock);
	}

But mptcp_userspace_pm_append_new_local_addr() also returns the ID when it
finds an existing entry with the same address and ID:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

If a first subflow uses this address and ID, and a second request with the
same pair fails to connect, is the entry freed while the first subflow still
uses it? A later MPTCP_PM_CMD_REMOVE for this ID would then fail, and the ID
could be given to another address.

The insertion also compares the ports, while the lookup used for the deletion
in mptcp_userspace_pm_lookup_addr() does not:

	if (mptcp_addresses_equal(&entry->addr, addr, false))
		return entry;

With two entries sharing an IP address but having different ports and IDs,
would the first one be removed instead of the one just added?

The next patch in the series, "mptcp: pm: userspace: cap extra_subflows on
Netlink subflow creation", describes this as a pre-existing issue to be
addressed separately, and the unconditional deletion is still there at the
end of the series.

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

[Severity: Low]
Is checking for TCP_CLOSE enough in __mptcp_pm_close_subflow() to
recognise a counter that was reset by a disconnect?

The check assumes that the msk stays in TCP_CLOSE until the racing
mptcp_finish_join() has dropped its accounting. But userspace can call
connect() or listen() as soon as mptcp_disconnect() has returned, and
both change the state synchronously, without waiting for a handshake:

CPU0 (softirq)
mptcp_finish_join()
    mptcp_pm_allow_new_subflow()       /* extra_subflows++ */

CPU1
mptcp_disconnect()
    mptcp_set_state(sk, TCP_CLOSE)
    mptcp_pm_data_reset()              /* extra_subflows = 0 */
mptcp_connect() or mptcp_listen()      /* TCP_SYN_SENT or TCP_LISTEN */

CPU0
    mptcp_data_lock(parent)            /* join refused */
    mptcp_data_unlock(parent)
    mptcp_pm_close_subflow()

If extra_subflows is still 0 at that point, the state is no longer
TCP_CLOSE, and the underflow message is logged for a race that this
patch intends to tolerate. That makes the message less useful as a
trace of an unknown imbalance.

If the socket has been reconnected and has already accounted an extra
subflow, the zero check is skipped and the count of the new connection
is decremented instead. With the in-kernel PM, this can also set
accept_subflow back to true while the limit is in fact reached, so one
subflow too many could be accepted, and a later close would then find
the counter at 0 on a live socket.

The impact is limited to a rate-limited message and a counter wrong by
one, and the window is narrow. The notes below the commit message
mention the off-by-one after a reconnection, but not the message, nor
the fact that connect() or listen() alone is enough to leave TCP_CLOSE.

Could the refused MP_JOIN be tied to the connection it was accounted
on, instead of relying on the current sk_state? If that is not worth
the complexity, could the code comment and the commit message at least
say that the message can still be seen in this case?

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens in
__mptcp_pm_close_subflow() if the socket has already left TCP_CLOSE because
it was reconnected?

mptcp_finish_join() accounts the MP_JOIN first, and only later accepts or
refuses it under the msk data lock:

CPU0 (softirq)
mptcp_finish_join()
    mptcp_pm_allow_new_subflow()       /* extra_subflows++ */

CPU1
mptcp_disconnect()
    mptcp_pm_data_reset()              /* extra_subflows = 0 */
connect()                              /* msk leaves TCP_CLOSE */

CPU0
    mptcp_data_lock(parent);
    ...
    mptcp_pm_close_subflow()           /* if refused */

For a refused join, would this either log the underflow message for a known
race, or remove a count belonging to the new connection?

If the new connection is already in TCP_ESTABLISHED, __mptcp_finish_join()
only checks sk_state and allow_subflows. Can the join then be accepted
without being counted, making its later close unbalanced?

The notes below the commit message mention the refused case as a theoretical
off-by-one, but not the accepted one. The code is unchanged at the end of the
series.

> +		return;
> +	}
> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but are the zero
check and this decrement in __mptcp_pm_close_subflow() safe against a
concurrent mptcp_pm_data_reset()?

The reset clears the counter without taking pm->lock:

net/mptcp/pm.c:mptcp_pm_data_reset() {
	...
	memset(&pm->reset, 0, sizeof(pm->reset));
	...
}

mptcp_disconnect() calls it with only the msk socket lock held, while
mptcp_finish_join() updates the counter in softirq with only pm->lock held.

If the memset() lands between the load and the store done here for a refused
MP_JOIN, is the reset lost, leaving a stale non-zero count on the
disconnected socket? The increment in mptcp_pm_allow_new_subflow() looks
exposed in the same way.

If the compiler reloads the field for the decrement, could 0 - 1 also give
255 despite the clamp?

In both cases, the PM would see extra subflows that do not exist after a
reconnect.

The notes below the commit message defer this to an mptcp-next patch, "mptcp:
pm: take pm->lock in mptcp_pm_data_reset()". The race is still present at the
end of this series.

>  	    mptcp_pm_is_kernel(msk))
>  		WRITE_ONCE(msk->pm.accept_subflow, true);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9%40kernel.org
