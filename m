Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902191;
	b=JfhhhBkxvNaPU+tauX/kG8VR+nJmCKyjZ2VJqHvuHpc3Ut8QmWQE0s9RVhXu5DAEF/rk
	 RHCbDLhKJ2/8HJaOxcf9HZks+B0HsVj8Ge3ZTgbc7YAQ/tBxGqfGcophiCG0c4Sw5py6q
	 e/WgNCY7zRGWuDStiQAQDjXzfhUE5ipfsgiGeb1NnWFXVyw/7bw9oML9EyutoDuyBQe3C
	 aXsvf7tcn5ignPfYdllgb/MJE3mwegvAtuTGse1xct0p8E9eLrkaIVx5kCzso0docz8Ek
	 MpOu67lH0iw/npXEp7yGT3u3U/5bl7Z5RZgBPlT9D4oq6zIe2bZUUzrxDryrH1ARKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902191;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8wf7SmZ5hAbzNx6Ck2ime6/+IJJKsC1fpH5PdRjvml0=;
	b=GdKNZWnVk6RTX1Sthi1Wv1Oy244FcfXoxFOo0Zx9ExBuT6uwip5O8GfeqmlcR0Ej76td
	 EDRRN6+1ktpeWed8iDpur23mB5lGU2l3hfsKdsObO/voe8CooKRJHU0ihKyK+U02jrz2c
	 srwweOZTn7JaPdi0h9/eSjZNFn9YddrLdcIlHxQW33CMXrQCmvOLPK2yvKqJWUrN/hHyN
	 UIgkGjUoRx1UGjINq5fTn24/ikDCiK3qvAmtubVEtLje00YyNY8p6wF0tbZRkqvvF72yd
	 TIhalT3w3znZlsCC15RigfIucpYLCDDQlV5JD3HBtKc8jrUcXWCSaELUlrXOloQz6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6oT3wlU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB4C606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 01:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6oT3wlU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5909D1F000DA;
	Tue, 22 Dec 2026 01:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902191;
	bh=8wf7SmZ5hAbzNx6Ck2ime6/+IJJKsC1fpH5PdRjvml0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=j6oT3wlUPnOxwUiisZS4lIqqRoYOON5LroYqzds2Xw/uoMqSuCI2RxSM3Vzr6rv/Y
	 sGRAMWnFJHC3iWOna+Fkb1WZ0pm79CjMOB5CaIyA2gRXFjbq6BSZDrg14zEEdQV3Pk
	 awVM2tLp1t4E4NuCyArVv9Ld8+x9Odgp3FpG+iXQvOr1/izABjMhzkkYcxZHRDeqJT
	 Tw0CdFkgSAiYjRD0zyhRrNXzEK0iUj3RmBP44dX9GHw3u+KZtB5z6K3WmphhWAYXrH
	 I6qKAg9Wx3WE5ss+4xejNGk/fC9aUNYu+WFQMXrxsJZ2X4W/DcpfMHaVZclg0Stfbo
	 B20c0z4oJuMIQ==
Subject: Re: [PATCH mptcp-next v5 6/7] mptcp: pm: kernel: skip not fully
 established msk
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Tue, 22 Dec 2026 01:16:30 +0000
Message-ID: <179790219091.3131.812340299054818904@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-6-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-6-cfe29618da22@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Removing or changing an endpoint can race with a connection
  that is just becoming fully established.

--

mptcp: pm: kernel: skip not fully established msk

With this commit, the in-kernel PM skips connections that are not fully
established when endpoints are removed or flushed, or when their flags
change. The add path already does this. The check is a lockless
READ_ONCE(msk->fully_established) done before lock_sock().

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 95810e835b6fb..6fd645785d5c5 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1112,7 +1112,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		bool remove_subflow;
>  
> -		if (mptcp_pm_is_userspace(msk))
> +		if (!READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;
>  
>  		lock_sock(sk);

[Severity: Medium]

Can this skip race with a connection that is just becoming fully
established, so that the connection keeps using the deleted endpoint?

Before this patch, lock_sock() was always taken here. That serialized this
loop with mptcp_worker(), which walks pernet->endp_list while holding the
msk socket lock. Now the msk can be skipped without taking the lock.

On the delete side (CPU0), mptcp_pm_nl_del_addr_doit() does:

	list_del_rcu(&entry->list);
	__clear_bit(entry->addr.id, pernet->id_bitmap);
	spin_unlock_bh(&pernet->lock);

	mptcp_nl_remove_subflow_and_signal_addr(sock_net(skb->sk), entry);
	synchronize_rcu();

Between list_del_rcu() and the new READ_ONCE(), there is only:

- the release in spin_unlock_bh()
- rcu_read_lock() in mptcp_token_iter_next()
- refcount_inc_not_zero() in mptcp_token_iter_next(), a relaxed cmpxchg

mptcp_pm_nl_flush_addrs_doit() calls synchronize_rcu() before it iterates.
Here, synchronize_rcu() only runs after the iteration.

On the establishment side:

CPU1
__mptcp_subflow_fully_established()
    WRITE_ONCE(msk->fully_established, true);
mptcp_pm_fully_established()
    schedules the PM worker

CPU2
mptcp_worker()
    mptcp_pm_create_subflow_or_signal_addr()
        mptcp_mpc_endpoint_setup()
            entry = __lookup_addr(pernet, &mpc_addr);
            if (entry) {
                __clear_bit(entry->addr.id, msk->pm.id_avail_bitmap);
                msk->mpc_endpoint_id = entry->addr.id;
                backup = !!(entry->flags & MPTCP_PM_ADDR_FLAG_BACKUP);
            }
        select_signal_address() / select_local_address()

This looks like a store-buffering pattern. CPU0 stores to the list and
then loads fully_established. The other side stores fully_established and
then loads the list.

CPU0 has no full barrier here. On weakly ordered architectures (arm64,
POWER, RISC-V), CPU0 could then read fully_established as false and skip
the msk, while the worker still sees the deleted entry.

The worker could then:

- mark the deleted ID as used
- set mpc_endpoint_id to the deleted ID
- send an ADD_ADDR for the deleted address
- create a subflow from it

No RM_ADDR would be sent, and the counters would not be restored. If the
ID is later reused by a new endpoint, mptcp_endp_get_local_id() would map
it to ID 0 for this connection.

The same seems to apply to the new check in mptcp_pm_nl_set_flags_all().
entry->flags is updated under pernet->lock, with no barrier before the
lockless check. mptcp_mpc_endpoint_setup() could read the old BACKUP flag
while mptcp_pm_nl_set_flags_all() skips the msk. The MP_PRIO for the new
state would then never be sent. For a FULLMESH change, the
mptcp_pm_nl_fullmesh() call would be missed in the same way.

The commit message says:

    We can then safely skip those, as it was already done when adding new
    endpoints

On the add path, the worst case is a new endpoint that stays unused. Here,
the worst case is stale use of a removed or changed endpoint.

The same window seems to remain at the end of the series. The later
"avoid mptcp_pm_is_userspace checks" change only replaces
mptcp_pm_is_userspace() with !mptcp_pm_is_kernel().

Would it be enough to add synchronize_rcu(), as the flush path does before
mptcp_nl_flush_addrs_list(), or at least smp_mb()? It would go after
list_del_rcu() or the flags update, and before the lockless iteration.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22%40kernel.org
