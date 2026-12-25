Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158463;
	b=PpbnKrKvCQS9LqLA1wzUMPaZC6VdMi2zy2JL0nxOEpHiVxiAXPDJiCuLp/x0aIKiHkcj
	 f6aysMxq/IgM5L6Mv03r4RAQczpCWAnlSH4HpEkgJkRsivaMAVKM2qW/kdVLiipRocRmi
	 64E0peDeOCu188ohFbyvquxsihdSL04WhUCoGnI/UEgMtsBYtxczFgYyx/btnWdKHNn4Y
	 II1VqtqoRvUw1D8BlUEsKrvOS49dFFwRACAiaB8qYnF1EerPy0ZCT4300MLeKI5oW7j8g
	 cRvtQ0vxejmsGsXHywRehGrsKApFWhHPn2B+3bi5JwqltJWHGNvnNaW0e7F30fuMFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gkna6vn/5HClvsarB91EfKM2bCxOh0rYJ1RdQNr7TTQ=;
	b=o3kcOfQXXb/Y6FJt3pUHO5h8Zu6CTnrOZS4+O4bVCF0rA6cHq7NG2rKCugQ6CS8XPy7n
	 2jCNjc5kEgxQCkEuaIirEL/N7wMHu+ERK+TL2yGL2DuOEU2oXeDTfI+54XMDsqZurkLHv
	 imvFRwb2QWoaLR/zSoialSfOXPjY9zHsgysX59B8udw9Tk3/FG0OXv/6IuK45As21ErR1
	 W2/fdPEIH4/gUdbl01ubmhgOH3/a/4A+bh+RdszvySUqKzC7wQWdf9/9qIbsGnPT4OOY0
	 LGwq8ev59aKqLEE7M2/mA8nI56U8oPG75rtanSLc+CobOyirmtBUhUbbHlbkJZPhDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frmKYMtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96643606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frmKYMtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80E11F000D9;
	Fri, 25 Dec 2026 00:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158463;
	bh=gkna6vn/5HClvsarB91EfKM2bCxOh0rYJ1RdQNr7TTQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=frmKYMtDMBTLRD2NJi7qzysFJRcbrQHwBd38i3HWPEhaSKv+ojI7aRX7QpSyPh/bR
	 sE2YYBVLRUNTrhT/bsIg+fQRkaiO0SCkeHdo9BZ/JPu5Bp4bKC4tUa0tC2hiPjUien
	 8kqm34IdHhUkulgLZFa0B2iJEsymq5Bt5MSfrdZ+X8/dGiSioClKGrKlvGnlKsF+a4
	 kN7t5Sn7gAowy83pAbWtnrVhHETXDeAaY/BuUbixOkcwQzwuLfHlQQo+tGbaaV2CqO
	 NZTTxdMWmzIz7FMOdyRpMmWt7DnjbRyk4oYPKgSHT1c59LWAMsVkOVLo41oyn0jcyC
	 69NLnJuSJAs3Q==
Subject: Re: [PATCH mptcp-next v7 7/9] mptcp: pm: kernel: skip not fully
 established msk
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:42 +0000
Message-ID: <179815846251.3131.10732123221066607244@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-7-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-7-b2675bf64324@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A 'backup' flag change made before the connection is fully
  established can now be lost for that connection.
- [Medium] Skipping msks that are not fully established also skips the
  reset of msk->mpc_endpoint_id when the matching endpoint is removed.
- [Medium] The new msk->fully_established check is done before
  lock_sock() and is not repeated once the lock is held.
- [Low] The commit message does not mention one user-visible effect of
  the new check in mptcp_pm_nl_set_flags_all()…
- [Low] mptcp: missing StoreLoad barrier before lockless
  fully_established read

--

mptcp: pm: kernel: skip not fully established msk

This commit makes the in-kernel path manager skip MPTCP connections that are
not fully established (not ready yet, or after a fallback to TCP) when
endpoints are removed or flushed, or when their flags are changed. The new
check of msk->fully_established is lockless and is done before lock_sock().

> After a fallback, the connection is no longer closed either when
> removing the ID 0 endpoint, or the one used by the initial subflow, as
> with plain TCP connections.

[Severity: Low]
This isn't a bug, but could the commit message also mention the fullmesh flag
change here?

Before this patch, toggling fullmesh on the subflow endpoint linked to the
initial subflow of a fallback connection did this:

mptcp_pm_nl_set_flags_all()
  mptcp_pm_nl_fullmesh()
    mptcp_endp_get_local_id()                 <- returns 0
    mptcp_pm_rm_subflow()                     <- closes the initial subflow
    mptcp_pm_create_subflow_or_signal_addr()  <- returns early, as the msk is
                                                 not fully established

The only subflow was then closed and not recreated. With the new check in
mptcp_pm_nl_set_flags_all() in net/mptcp/pm_kernel.c, the connection now
survives, but the list of effects after a fallback only covers endpoint
removals.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 939225eb8aed2..3c8659043415e 100644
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
Does the commit message's argument for not having a memory barrier hold
on weakly ordered architectures?

It says that a connection becoming fully established at the same time
only looks at the endpoints later on, so once they have been modified.
But nothing orders the endpoint update before this lockless read:

CPU 0 (netlink)                     CPU 1 (msk)
list_del_rcu(&entry->list)
  or entry->flags = ...
spin_unlock_bh(&pernet->lock)
READ_ONCE(msk->fully_established)
  -> false, msk skipped
                                    WRITE_ONCE(msk->fully_established,
                                               true)
                                    mptcp_worker() or MP_JOIN SYN
                                      -> reads the old endpoint state

The spin_unlock_bh() is only a release, and the
refcount_inc_not_zero_acquire() in mptcp_token_iter_next() is only an
acquire. Together, they don't prevent the read of fully_established from
being done before the list_del_rcu() or the entry->flags store is
visible to the other CPU. Before this patch, lock_sock() was always
taken here for the in-kernel PM, which serialised this with the worker.

This is not a memory safety issue, as the removed entry stays valid
until the end of the RCU grace period. But the skipped msk is not fixed
up later on:

- after a removal in mptcp_pm_nl_del_addr_doit(), it can keep a subflow
  or an ADD_ADDR linked to the deleted endpoint, with a stale
  mpc_endpoint_id, id_avail_bitmap, local_addr_used or
  add_addr_signaled

- after a change in mptcp_pm_nl_set_flags(), it can miss the backup or
  fullmesh update, as mptcp_pm_nl_set_flags_all() has the same check

The window is small, and the v7 notes say that an extra barrier is not
worth it. But mptcp_pm_nl_flush_addrs_doit() already calls
synchronize_rcu() before iterating over the connections. Could
mptcp_pm_nl_del_addr_doit() do the same, by moving its existing
synchronize_rcu() before the call to
mptcp_nl_remove_subflow_and_signal_addr()? That would not need an extra
barrier or lock.

For mptcp_pm_nl_set_flags(), would an smp_mb() after the
spin_unlock_bh(), with a comment describing what it pairs with, be
acceptable? If not, could the commit message say that this race is
known and accepted, instead of saying that the endpoints are always
seen as modified?

[Severity: Medium]
Can this leave a stale msk->mpc_endpoint_id behind after a fallback?

The goto next also skips this reset, done later in
mptcp_nl_remove_subflow_and_signal_addr():

	if (msk->mpc_endpoint_id == entry->addr.id)
		msk->mpc_endpoint_id = 0;

The new check in mptcp_nl_flush_addrs_list() has the same effect, because the
reset in mptcp_pm_flush_addrs_and_subflows() is no longer reached.

mptcp_disconnect() calls mptcp_pm_data_reset(), which only covers msk->pm, so
the old ID is kept if the socket is reused. mptcp_mpc_endpoint_setup() only
overwrites it when an endpoint matches the new initial subflow.

If the socket is reconnected from an address that is not an endpoint, and the
ID is reused for another address, would that unrelated endpoint then be
handled as the ID 0 one in mptcp_pm_create_subflow_or_signal_addr()?

	/* Special case for ID0: set the correct ID */
	if (local.addr.id == msk->mpc_endpoint_id && !local.addr.port)
		local.addr.id = 0;

	/* local_addr_used is not decr for ID 0 */
	if (local.addr.id)
		msk->pm.local_addr_used++;

In this case:

- the ADD_ADDR or MP_JOIN is sent with ID 0, and local_addr_used is not
  incremented

- removing this endpoint later can also close the initial subflow

- if an endpoint matching the initial subflow is added in between,
  mpc_endpoint_id moves to that one. Removing the unrelated endpoint can then
  reach WARN_ON_ONCE(msk->pm.local_addr_used == 0) in
  __mark_subflow_endp_available()

The missing reset in mptcp_disconnect() predates this patch, but a removal
after a fallback, or before a reconnected msk is fully established, used to
clear the field.

Could mpc_endpoint_id be reset in the disconnect path to cover all these
cases?

[ ... ]

> @@ -1333,7 +1336,8 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
>  	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
>  		struct sock *sk = (struct sock *)msk;
>  
> -		if (!mptcp_pm_is_userspace(msk)) {
> +		if (READ_ONCE(msk->fully_established) &&
> +		    !mptcp_pm_is_userspace(msk)) {
>  			lock_sock(sk);
>  			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);

[Severity: Medium]
Should fully_established be checked again once the socket lock is held?

The commit message covers a connection becoming fully established at the same
time, but what about the opposite transition?

Netlink side                          Application
READ_ONCE(msk->fully_established)
  -> true
                                      disconnect()
                                      connect() with the same socket
lock_sock(sk)
mptcp_pm_flush_addrs_and_subflows()
  -> applied to the new connection

The same pattern is present in the three other loops modified here. The two
endpoint removal loops, mptcp_nl_remove_subflow_and_signal_addr() and
mptcp_nl_remove_id_zero_address(), are fixed later in the series by "mptcp:
pm: kernel: no RM_ADDR after a disconnect".

mptcp_nl_flush_addrs_list() and mptcp_pm_nl_set_flags_all() still have no
check under the lock at the end of the series. Can the initial subflow of the
new connection be closed in these two cases?

- For a flush, this can happen if the new connection uses the address of a
  flushed endpoint.

- For a fullmesh change, mpc_endpoint_id is not reset by mptcp_disconnect(),
  so mptcp_endp_get_local_id() can still return 0. mptcp_pm_nl_fullmesh() then
  calls mptcp_pm_rm_subflow() with ID 0, without checking the source address.

This outcome was already possible before this patch, which had no check at
all, but the new check does not reliably skip these connections.

Would it make sense to check both the token and fully_established again under
the lock in these two loops as well?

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
Could a backup flag change be lost here for a connection that is not fully
established yet?

The commit message says that such a connection only looks at the endpoints
later on, from the worker. But mptcp_pm_fully_established() in net/mptcp/pm.c
only schedules this worker when work_pending is set:

	if (READ_ONCE(pm->work_pending) &&
	    !(pm->status & BIT(MPTCP_PM_ALREADY_ESTABLISHED)))
		mptcp_pm_schedule_work(msk, MPTCP_PM_ESTABLISHED);

And mptcp_pm_kernel_init() leaves it false when there are no signal endpoints,
and either no subflow endpoints or an extra subflows limit of 0:

	WRITE_ONCE(pm->work_pending,
		   (!!mptcp_pm_get_endp_subflow_max(msk) &&
		    subflows_allowed) ||
		   !!mptcp_pm_get_endp_signal_max(msk));

An endpoint matching the initial subflow can still exist in this
configuration, for example one without the signal and subflow flags.

If backup is set on this endpoint while the initial subflow is established at
the TCP level, but msk->fully_established is still false, the msk is skipped.
mptcp_mpc_endpoint_setup() is then not called once the connection is fully
established, and no MP_PRIO is sent.

Before this patch, mptcp_pm_mp_prio_send_ack() handled this case, because
__mptcp_subflow_active() only requires fully_established for request_join
subflows. The request was also kept during the MP_CAPABLE phase, because
mptcp_established_options_mp_prio() leaves send_mp_prio set when it cannot be
sent with an MPC option.

Does the peer then keep treating the initial subflow as non-backup until a
later PM event, or until the flag is toggled again?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
