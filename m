Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641420;
	b=SZFQZYFpvgWkrZlxxg6MF/3K0EXJ+nUHr2gG+juDaVMWOfJOzg96HIo81Z44PMzY5rAz
	 hcPfY9T4wV0dc+2y7mlgorLvKMf8tvEbsjR8ELLvmhNYps7lh/nn4ss/v8MIyoLfw76rB
	 ohQCE6pKp8yO0RX/jRVVJXYtvqsZhXIX5pmSektdt4VMR2lU3WPtcysL1wZAsTMYNgeax
	 D5HbhuEqEtyXK3EeuDgMjN+39QjVGglo2I94/2MQktiK1537sUiH27A+OVCd9Q/WTHNdG
	 58GfnTrz3oP8Ams+p1JH4JEIxTh5Fl+Ke+Wk8ko9kU8SnMtMiIcJc5DuGa23y7d2lYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641420;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VBJ3YNzDSuoRsdGgG8OlLu5P3W0dobGx+W6T79JgVDs=;
	b=PBkcLNuWxcBj1tt6S0PvuRGN1KVYF0bQArB5xFZQw0klLQHf1j4WzEsg2CRfYp/ybJc5
	 69ApaX9qD59/DmgVvlLlLYk3y5BSHC5/h6tZ2K+b+0hDY70EWzWvFrmZupos2ssvhVSkP
	 iF5wtkY9870vDedG+3I8QvG9Py+EKuFvB9YLb2etSakZ93ct3JOxuQe2FRpIVyMTFxMmv
	 9de147L+pLC8bS3AR8a1Z6iJzMN9xFzqTc9QrS7J5QTdesFjsQhjxx9iCq0xXpZ7wIVJ4
	 wZkMQUHU7/uId8IKqe/jOP/xINFFFr94lHw9X2il86zrpEyTEwRFlo3ENq0wq6bMuCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9uHDj9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46063606A32E
	for <mptcp@lists.linux.dev>; Sat, 19 Dec 2026 00:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9uHDj9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9C01F000D9;
	Sat, 19 Dec 2026 00:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797641419;
	bh=VBJ3YNzDSuoRsdGgG8OlLu5P3W0dobGx+W6T79JgVDs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y9uHDj9n8WVRVoByhI1PJyqhr2v9qnE+JhPXkOo0+PPnNIuC09QSfO4QrdRz4ivEf
	 lvekCAkpm4A3eV4RGH1sBZ9/Yzu63+SlQbsLA/fNvt/WxiHqFa9PucfS0lPhcD+hYR
	 YUvVw1z7/r2jz2Nla9e7EavHWB//sunPAwTwE7f3Cxo/jFZXWGYFeV6/y9tSckbP0M
	 JqpiiHmHcsI5jSxXCYP8v7tLngcJKqoSqrG6Eh0ozEFIN+nA7TUSihqGiVabunKFhf
	 S/2MsswErg2ZIUwDs/PgkMWcdsc9fMq+o1QevD3baTqBC1J53nZ17/JgPJabeN6KE0
	 QuTzO3560TqYA==
Subject: Re: [PATCH mptcp-next v4 5/6] mptcp: pm: kernel: skip not fully
 established msk
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Sat, 19 Dec 2026 00:50:19 +0000
Message-ID: <179764141922.3145.14762401114852477551@kernel.org>
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-5-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-5-a171e6dc2bfc@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch says these connections can be "safely skip[ped], as
  it was already done when adding new endpoints".
- [Low] The commit message does not say that skipping a connection that
  is not fully established is permanent.

--

mptcp: pm: kernel: skip not fully established msk

This commit makes the kernel PM skip MPTCP connections that are not fully
established when it removes endpoints, flushes them, or changes their
flags. The add path already did this. One side effect is that removing
the ID 0 endpoint no longer closes the initial subflow of a connection
that is not yet fully established.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 47c6ccb0a29e4..9002109f82353 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1107,7 +1107,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		bool remove_subflow;
>  
> -		if (mptcp_pm_is_userspace(msk))
> +		if (!READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;

[Severity: Medium]
The commit message says:

  We can then safely skip those, as it was already done when adding new
  endpoints.

Do the removal paths really match the add path here? A missed add is
picked up later, when the ESTABLISHED worker reads the updated endpoint
list. A missed removal doesn't seem to be replayed by anything.

A kernel PM msk can already hold endpoint state before it is fully
established. Say an out-of-order MPC segment carrying ADD_ADDR arrives
before the in-sequence ack. check_fully_established() returns
subflow->mp_capable, and then:

mptcp_incoming_options()
  mptcp_pm_add_addr_received()      /* no fully established check */
    -> PM worker
       mptcp_pm_nl_add_addr_received()
         mptcp_mpc_endpoint_setup()
           __clear_bit(entry->addr.id, msk->pm.id_avail_bitmap);
           msk->mpc_endpoint_id = entry->addr.id;
           msk->pm.status |= BIT(MPTCP_PM_MPC_ENDPOINT_ACCOUNTED);
         fill_local_addresses_vec() /* can clear bits, bump local_addr_used */
         __mptcp_subflow_connect()
           if (!mptcp_is_fully_established(sk))
               goto err_out;

The err_out path only calls mptcp_pm_close_subflow(), so the changes to
id_avail_bitmap, local_addr_used and mpc_endpoint_id are kept.

If that endpoint is deleted during this window, the new check skips the
msk, so this code never runs for it:

		if (entry->flags & MPTCP_PM_ADDR_FLAG_SUBFLOW)
			__mark_subflow_endp_available(msk, list.ids[0]);
		else /* mark endp ID as available, e.g. Signal or MPC endp */
			__set_bit(addr->id, msk->pm.id_avail_bitmap);
		...
		if (msk->mpc_endpoint_id == entry->addr.id)
			msk->mpc_endpoint_id = 0;

In the same way, mptcp_nl_flush_addrs_list() now skips the bitmap_fill()
and local_addr_used = 0 reset in mptcp_pm_flush_addrs_and_subflows().

When the msk later becomes fully established, mptcp_mpc_endpoint_setup()
returns early because MPTCP_PM_MPC_ENDPOINT_ACCOUNTED is already set. So
nothing recomputes this state.

Endpoint IDs get reused: del clears the id_bitmap bit, and flush resets
pernet->next_id to 1. After that, could mptcp_endp_get_local_id() map an
unrelated new endpoint that has the old ID to local ID 0 for this
connection?

If so, deleting that new endpoint later would send rm_subflow for ID 0,
which might close the real initial subflow. The ID bit of the re-added
endpoint would also stay cleared, so this connection would never use it.
In the same window, mptcp_pm_nl_set_flags_all() can skip sending MP_PRIO
for the MPC endpoint that was already accounted.

There also seems to be a window that depends only on memory ordering. In
mptcp_pm_nl_del_addr_doit():

	list_del_rcu(&entry->list);
	__clear_bit(entry->addr.id, pernet->id_bitmap);
	spin_unlock_bh(&pernet->lock);

	mptcp_nl_remove_subflow_and_signal_addr(sock_net(skb->sk), entry);
	synchronize_rcu();

Between list_del_rcu() and the lockless READ_ONCE(msk->fully_established)
there is only a release (spin_unlock_bh()), rcu_read_lock() and a
successful refcount_inc_not_zero(). None of these is a full barrier.

On weakly ordered CPUs, can the remover read fully_established as false
while __lookup_addr() in the ESTABLISHED worker still finds the deleted
entry? The old unconditional lock_sock()/release_sock() pairing ruled that
out.

The later commit "mptcp: pm: kernel: avoid mptcp_pm_is_userspace checks"
only turns mptcp_pm_is_userspace() into !mptcp_pm_is_kernel(), so it does
not change any of this.

> @@ -1153,7 +1154,9 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
>  		struct mptcp_addr_info anno_addr;
>  		bool announced;
>  
> -		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
> +		if (list_empty(&msk->conn_list) ||
> +		    !READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;

[Severity: Low]
The commit message says:

  When removing the ID 0 endpoint, the initial subflow of a connection not
  fully established yet is then no longer closed, but such connections are
  usually not in this state for long.

Could the message say that this skip is permanent for that connection?

Removing ID 0 is a one-off action per connection. It doesn't change the
pernet endpoint list. Nothing on the ESTABLISHED path redoes it, either in
mptcp_pm_create_subflow_or_signal_addr() or in mptcp_mpc_endpoint_setup().
So a skipped connection keeps its initial subflow and never sends
RM_ADDR(0).

An idle active-side connection can also stay not fully established for a
long time. check_fully_established() only marks it established on an
in-sequence DSS ack or an ADD_ADDR from the peer.

The v3 changelog note ("not applied to it, even later on") says this, but
it sits below the --- line and won't reach git history.

A related case is also not mentioned. Since "mptcp: no longer
fully_established after a fallback", __mptcp_try_fallback() clears
fully_established. A connection that announced an ADD_ADDR and then fell
back now keeps its anno_list entry and ADD_ADDR timer when the endpoint is
removed in mptcp_nl_remove_subflow_and_signal_addr() or flushed.

This looks harmless. mptcp_pm_add_addr_timer() is bounded by
ADD_ADDR_RETRANS_MAX, and the list is freed on close. Could it still be
mentioned in the commit message?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc%40kernel.org
