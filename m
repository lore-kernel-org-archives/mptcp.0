Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682729;
	b=ZVmaHJSD2XUUzRbTX8SpIE3v66/Mo3rndRv1hIRarZCn4j0N9K8RYZnq4qm5xdSb+env
	 MQaVjJ9yJQ9IW/YwVOiKsNwmYLPVg6a4OoApOJgCVfYk3yheyGCCYP+E1Rj4G/DIMNPlC
	 RYB0/dL6FBHCZL3oLiMd8yysmoTyFGm+wRG0zMe4VaWXZHTg9eX5Uc16fe/rxK8WOmasq
	 pPn/ZOoxv52wdGZLa/ahplWqY782ri/f26nXAudl12uEqRbvZVCwIz2H38oVGctA6hzAf
	 BjU7QfGJdRRfZNC28CcTKvTEsMd68UP+PB7ImGbYdYPRTiJ+GWWlPNXyyIi884jp1nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682729;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OYiSYnBncJUh3ADvuzngdgVOyUicasnRj59x6Ro5DAw=;
	b=z2X0kJ7TixwTK1OsOfF83JfoiZKdeWm50hXqGO+avzOfPdYY9RT4KTuQm69oH7GwDkWp
	 M1vV85j118JAraRVjhufKTBojBH4VdpMxpQ9/2qKynWwhtnkxz6Mq5mIPn8Kh4om8upEx
	 kKSQJf3yk3ro2k6uLSrqLYp5YeRLmpve5bs9SAdb41dJLjyPHTbTZDnMQhkwn4jXr+3W1
	 lxQs2OYmmcNuFy+t3TgjeI4NwXG0lEHlO7Wwt6CcPpqLY8OTRYb40dPSm9k90eA1ofN1S
	 MJvFGARoOnAD0ztdpALmrzRy9A8mYsKo9zrSD4d74TEEf815FnsrTZVGBjJOclwUGqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gW5L2Ao9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83BD606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 02:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gW5L2Ao9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892851F000DB;
	Thu, 31 Dec 2026 02:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682728;
	bh=OYiSYnBncJUh3ADvuzngdgVOyUicasnRj59x6Ro5DAw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gW5L2Ao9SafcmDwlbylC3ME05iZNR+5DdCOsOSVVr1mQOf4eo92h7ANisvwFgK3Er
	 kP64yzWlqvXoLPS+EH7JnfJaWbxpTVOuBkkYYFyz8rBLCGQZ4fIrstf8V3zRZd5+B8
	 gm6hL/cTjMzq0a6uve1xsEuO5TK+ckN9bBtwHgoE4dLotIQf6L0n1r1pBs1doe2c4W
	 ZlJuKtKKMDmlYIx16DW4okcVIPepLTrohF7Do3QmpNJF670mDDutOyxTyU+TKKkDTY
	 sbX9d0ARTHpVWTss9EruiuocpWr4uuFdkECPI9YagIGrhheeOpKPu59CWg0e8bR71q
	 8z99GbUxdXYsw==
Subject: Re: [PATCH mptcp-next v8 8/9] mptcp: pm: kernel: skip not fully
 established msk
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 02:05:28 +0000
Message-ID: <179868272814.3131.8803166049151171032@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-8-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-8-97918e12732b@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_pm_nl_set_flags_all() (net/mptcp/pm_kernel.c:1554) now
  skips every msk that is not fully established.
- [Low] mptcp: missing StoreLoad barrier before lockless
  fully_established read

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  msk->mpc_endpoint_id is not reset by mptcp_disconnect()…
- [Medium] At this commit, the four modified loops in
  net/mptcp/pm_kernel.c read msk->fully_established before lock_sock(sk)…

--

mptcp: pm: kernel: skip not fully established msk

This commit makes the in-kernel path manager skip connections that are not
fully established, or that fell back to TCP, when endpoints are removed or
flushed, or when their flags are changed. The check is lockless, as it
already was when adding new endpoints.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index bdaf600d907f5..2cb3eb16c6222 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1139,7 +1139,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		bool remove_subflow;
>  
> -		if (mptcp_pm_is_userspace(msk))
> +		if (!READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;

[Severity: Low]
The commit message says that omitting the barrier is OK in practice, but
can both sides miss each other's update here on weakly ordered
architectures?

Before this patch, lock_sock(sk) was always taken for the in-kernel PM,
and that ordered the endpoint update with mptcp_worker(). Now
msk->fully_established is read first, and a skipped msk never gets to
the lock.

In mptcp_pm_nl_del_addr_doit(), only spin_unlock_bh(&pernet->lock) and
the refcount_inc_not_zero_acquire() from mptcp_token_iter_next() sit
between list_del_rcu() and this read. A release followed by an acquire
on a different variable doesn't order an earlier store against a later
load, so this looks possible:

path manager                         connection being established
mptcp_pm_nl_del_addr_doit()
  reads fully_established: false
                                     __mptcp_subflow_fully_established()
                                       fully_established = true
                                     mptcp_worker()
                                       still finds the endpoint in
                                       pernet->endp_list
  list_del_rcu() becomes visible
  msk is skipped

The worker running later on doesn't seem to be enough to exclude this,
as nothing forces the store to be visible before the flag is read.

There is no use-after-free, because synchronize_rcu() is still called
before the entry is released. But the msk can keep using or announcing
the removed endpoint, with a stale mpc_endpoint_id, its ID still cleared
in pm.id_avail_bitmap, and local_addr_used or add_addr_signaled not
decremented.

mptcp_pm_nl_set_flags() has the same pattern: entry->flags is updated
under pernet->lock, then mptcp_pm_nl_set_flags_all() does the lockless
read. In this case, the connection can miss a backup or fullmesh change.

The window is very small, and it needs an endpoint change racing with
the establishment. But the result is not corrected later on for this
connection, and mptcp_pm_nl_lock_sock(), added at the end of the series,
keeps the same lockless read before taking the lock.

mptcp_pm_nl_flush_addrs_doit() already calls synchronize_rcu() before
iterating over the connections. Could mptcp_pm_nl_del_addr_doit() do the
same, by moving its existing synchronize_rcu() before the call to
mptcp_nl_remove_subflow_and_signal_addr()? For mptcp_pm_nl_set_flags(),
would an smp_mb() after the unlock be acceptable, and is the
establishing side ordered enough to pair with it?

If this is not worth fixing, could the commit message say that such an
update can be missed, instead of saying that the endpoints are always
read once modified?

[Severity: Medium]
This is a pre-existing issue, but can a stale msk->mpc_endpoint_id survive
connect(AF_UNSPEC) followed by a new connect() on the same socket?

mptcp_disconnect() in net/mptcp/protocol.c clears fully_established and calls
mptcp_pm_data_reset(), but neither of them resets mpc_endpoint_id. The field
is in struct mptcp_sock, outside the pm->reset group.

On the new connection, mptcp_mpc_endpoint_setup() only overwrites it when an
endpoint matches the new initial address:

	entry = __lookup_addr(pernet, &mpc_addr);
	if (entry) {
		__clear_bit(entry->addr.id, msk->pm.id_avail_bitmap);
		msk->mpc_endpoint_id = entry->addr.id;

If none matches, the endpoint with the stale ID is treated as ID 0 by
mptcp_endp_get_local_id() and mptcp_pm_create_subflow_or_signal_addr(). It
can then be announced or used with ID 0, and removing it can target ID 0 and
close the initial subflow.

This patch slightly widens the exposure: the only two places setting the
field back to 0 are in mptcp_nl_remove_subflow_and_signal_addr() and
mptcp_pm_flush_addrs_and_subflows(), and both are now skipped after a
fallback or before the connection is fully established.

The changelog says this is fixed by "mptcp: pm: reset MPC endpoint ID on
disconnect" in another series, which could not be checked in this tree.

[ ... ]

> @@ -1185,7 +1186,9 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
>  		struct mptcp_addr_info anno_addr;
>  		bool announced;
>  
> -		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
> +		if (list_empty(&msk->conn_list) ||
> +		    !READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;
>  
>  		mptcp_local_address((struct sock_common *)msk, &msk_local);

[Severity: Medium]
This isn't a bug introduced by this patch, as the unlocked window was already
there, but can the ID 0 removal be applied to the wrong connection here?

msk->fully_established and the local address are both read before
lock_sock(sk), and neither is checked again once the lock is held:

path manager                         application
mptcp_nl_remove_id_zero_address()
  fully_established is true
  mptcp_local_address()
                                     mptcp_disconnect()
                                       fully_established = false
                                     connect()
  lock_sock(sk)
  mptcp_pm_remove_addr()
  mptcp_pm_rm_subflow()

In this case, the initial subflow of the next connection could be closed.

The checks before lock_sock() in mptcp_nl_remove_subflow_and_signal_addr(),
mptcp_nl_flush_addrs_list() and mptcp_pm_nl_set_flags_all() have the same
window.

This is resolved later in the series by "mptcp: pm: kernel: no cmd after a
disconnect": mptcp_pm_nl_lock_sock() checks the token and fully_established
again under the lock, and the local address is then read with the lock held.

[ ... ]

> @@ -1547,7 +1551,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
>  	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
>  		struct sock *sk = (struct sock *)msk;
>  
> -		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
> +		if (list_empty(&msk->conn_list) ||
> +		    !READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;

[Severity: Medium]
Is a backup flag change on the endpoint used by the initial subflow now lost
when the connection is not fully established yet?

Before this patch, mptcp_pm_mp_prio_send_ack() accepted the initial subflow
at this stage, because __mptcp_subflow_active() only rejects MP_JOIN
subflows. __mptcp_pm_send_ack() then set send_mp_prio and request_bkup, so
the request was kept until MP_PRIO could be sent.

The commit message says:

  a connection becoming fully
  established at the same time only looks at the endpoints later on, from
  the worker, so once they have been modified.

But mptcp_pm_fully_established() in net/mptcp/pm.c only schedules this worker
when work_pending is set:

	if (READ_ONCE(pm->work_pending) &&
	    !(pm->status & BIT(MPTCP_PM_ALREADY_ESTABLISHED)))
		mptcp_pm_schedule_work(msk, MPTCP_PM_ESTABLISHED);

And mptcp_pm_kernel_init() computes it like this:

	WRITE_ONCE(pm->work_pending,
		   (!!mptcp_pm_get_endp_subflow_max(msk) &&
		    subflows_allowed) ||
		   !!mptcp_pm_get_endp_signal_max(msk));

If the only endpoint matches the initial address and has neither the subflow
nor the signal flag, work_pending is false. mptcp_mpc_endpoint_setup() is then
not run on establishment, MP_PRIO is not sent and request_bkup is not set,
unless another path manager event runs this setup later.

The window is not always short: check_fully_established() only sets
fully_established after a DSS ACK or an ADD_ADDR from the peer, so an idle
client can stay in this state for a long time.

The last patch of the series keeps this behaviour, as mptcp_pm_nl_lock_sock()
also returns false when the msk is not fully established.

The commit message describes the ID 0 and fullmesh behaviour changes, but not
this one. Should the backup change still be recorded for these connections,
or should this case be mentioned there as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b%40kernel.org
