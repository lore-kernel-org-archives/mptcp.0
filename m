Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158464;
	b=O6FSDfC0kUhjUiPGdXt3wE0ePSCz9/hZ/1I7h2XuIqP+HYpZ3caOUPqjKVGUSpnVZttI
	 aIREt4GI554VDalwhhz5V5mWruBJDQSvxumNsrGevauSARp+69v4Za2FmiFPSCKFdoj+V
	 7g8jC7oEbQCTvH+/mJJBdQjHoOyAUYkaP+vh12+x2kfgAsAJrKuNFTyOBJaEkTam8GmZ2
	 i5Ef1EdCtLr9KCjgAacQtS68AtWpn7Pz89wvT4c49vM5LHRp/wqBuwiZyfuyg26BEnOTj
	 u8PJYTftaXRXa70czmDFaicWRAOeilIBTQAC+zjR1MFDCZHEK30+eUKvNiXfcLoc1tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158464;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IAGeZ5bCT8E9t0zAlQFM5zJSa1sdu61rf9w7EQtYRos=;
	b=kFtWHi5+3DgGXuC9BbOgZDjNt97teG5jTQwSog3FuD3yCF0UllibMCfuGmDCsAW9+Hxl
	 +dN0vbOZyZNzbeP1I4HBsQl+xI7EQ9X2YaBjA9FGUYt1YaleSTIQCOae8DgSFfCyQp5Ai
	 kYdKG46yhnWdgvPw+TBvP8p9O4EX+dfVAe49YkQbWdyOTymJZ6k5KKtmlv5dJ5hkhzt40
	 CqBRxkpgA0eN8pB86+QiXh/QMPt/MVykkqnwxlBstrG9cbn6m7OZSYTWyUG+sdlP5ZV0W
	 fukjj0nxIes2FHb5A6gzJNkQ8DX04Gm8FJtMZcKh6Oxx7Jzzdihq3aLN9/CYjekMbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XsAbvo/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A91E606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsAbvo/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9181F000D9;
	Fri, 25 Dec 2026 00:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158464;
	bh=IAGeZ5bCT8E9t0zAlQFM5zJSa1sdu61rf9w7EQtYRos=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XsAbvo/kF1WplzOqVPOzz3DaNULKh41MN9xhNKG60C6jyF8CsDauDQiS7vC07PFxX
	 mE8Cu4s4w/FIOEZVa44cSKzA4UhjdefIZlJZIIpWGQbgCrUzBeyl9rliiw8sGbsKVx
	 0UFyE/fX2VRQMbzwLt2/WrriHvfG1u8FID3ccaGvWdDnbCsm6WrhGYh5j2afOKBYW9
	 NlTzDYsHeKra8LuBs3V35oLe5fZWCsd4256X4aR0LZbi1V0vu2GS68nAUfKW5WYN8h
	 zMoSlVkoesNO8Jevw5fLSh8JE55Xyd1Ja3a2oCPIgauDUGw+3tYh9FHuRNp64NG5QN
	 S7rRo2gplggHA==
Subject: Re: [PATCH mptcp-next v7 8/9] mptcp: pm: kernel: no RM_ADDR after a
 disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:43 +0000
Message-ID: <179815846336.3131.11036529064626898714@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-8-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-8-b2675bf64324@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch re-checks `fully_established` and the token under the
  msk lock in only two loops.
- [High] mptcp_nl_remove_id_zero_address() (net/mptcp/pm_kernel.c) still
  reads and compares the msk local address before lock_sock(), and…
- [Medium] The new `goto unlock` in
  mptcp_nl_remove_subflow_and_signal_addr() (net/mptcp/pm_kernel.c) also…
- [Medium] mptcp_nl_add_subflow_or_signal_addr() (net/mptcp/pm_kernel.c)
  has the same check-before-lock pattern and gets no re-check.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the
  userspace PM has the same race for the ID 0 removal.
- [Medium] This problem wasn't introduced by this patch, but the endpoint
  removal loops can skip an established connection when the one being…

--

mptcp: pm: kernel: no RM_ADDR after a disconnect

This commit makes two endpoint removal loops of the in-kernel PM check again,
once the msk lock is held, that the connection is still fully established and
still has the same token. This avoids queuing an RM_ADDR on a connection that
was disconnected, or replaced by a new one, while waiting for the lock.

> Once the lock is held, check again that the connection is still fully
> established, and that it is the same one, thanks to its token. The other
> loops are not modified: they don't queue any RM_ADDR on a closed
> connection, and the impact on the next one is limited, e.g. the endpoint
> linked to its initial subflow is not marked as used.

[Severity: High]
Is the impact on the next connection really limited for the other loops?

In net/mptcp/pm_kernel.c, mptcp_nl_flush_addrs_list() and
mptcp_pm_nl_set_flags_all() also check fully_established without the lock,
and then act on the msk without a new check:

mptcp_nl_flush_addrs_list() {
	...
		if (READ_ONCE(msk->fully_established) &&
		    !mptcp_pm_is_userspace(msk)) {
			lock_sock(sk);
			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
			release_sock(sk);
		}
	...
}

If the application disconnects and calls connect() again while one of these
loops waits in lock_sock(), the operation is applied to the next connection.
A blocking connect() releases the msk lock while waiting, so the initial
subflow can still be in SYN_SENT at that point.

mptcp_disconnect() doesn't reset msk->mpc_endpoint_id, so
mptcp_endp_get_local_id() can return 0 for the old endpoint, leading to:

mptcp_pm_flush_addrs_and_subflows() or mptcp_pm_nl_fullmesh()
  mptcp_pm_rm_subflow()                 <- list with ID 0
    mptcp_pm_rm_addr_or_subflow()
      mptcp_subflow_shutdown()
        tcp_disconnect()                <- if still in SYN_SENT

mptcp_pm_rm_addr_or_subflow() only skips subflows in FIN_WAIT1, FIN_WAIT2,
CLOSING and CLOSE. A connection attempt in SYN_SENT would then be aborted, and
an established connection would lose its initial subflow.

The flush case needs the next connection to use the same source address.
mptcp_pm_nl_fullmesh() has no address check, so it can also hit a connection
from another address.

The last patch of the series only changes the PM type checks in these loops.
Could the same check be added after lock_sock() in these two loops as well?

[Severity: Medium]
Can mptcp_nl_add_subflow_or_signal_addr() in net/mptcp/pm_kernel.c also have
a larger impact on the next connection than described here?

It reads the msk address before taking the lock, and uses it afterwards:

		mptcp_local_address((struct sock_common *)msk, &mpc_addr);
		mpc_addr.port = 0; /* entries for ID0 don't have a port */

		lock_sock(sk);
		spin_lock_bh(&msk->pm.lock);
		if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
			msk->mpc_endpoint_id = addr->id;

Suppose an endpoint is added for address A while a connection from A is
established, and the application disconnects and reconnects from address B
while this loop waits in lock_sock().

The comparison is still done with A, so the connection from B gets an
mpc_endpoint_id for an endpoint not linked to its initial subflow.

If the msk is only closed or connecting at that time, and no endpoint matches
its address, mptcp_mpc_endpoint_setup() still sets
MPTCP_PM_MPC_ENDPOINT_ACCOUNTED. The setup is then skipped once the connection
is established, and the wrong ID is kept.

This endpoint is then treated as ID 0: an additional subflow or an ADD_ADDR
uses ID 0, and removing the endpoint later sends an RM_ADDR for ID 0 and
closes the initial subflow. The new token check doesn't help there, because
this later removal targets the current connection.

Should the address be read under the lock, or the token be checked here too?

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 3c8659043415e..29dc256cf118a 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1137,6 +1137,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  
>  	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can this loop
skip an established connection when the one being examined disconnects?

mptcp_token_iter_next() in net/mptcp/token.c saves its position in the bucket
as a counter:

		sk_nulls_for_each_rcu(sk, pos, &bucket->msk_chain) {
			++num;
			...
			if (num <= *s_num)
				continue;

With connections A and B at positions 1 and 2 of the same bucket:

  - the iterator returns A, and s_num is set to 1
  - A disconnects while the loop waits for its lock, and
    mptcp_token_destroy() removes it from the bucket
  - B is now at position 1
  - the next call counts B as entry 1, and skips it

The endpoint removal is then never applied to B: its subflows using the
removed address are not closed, and no RM_ADDR is sent.

The loop in mptcp_nl_remove_id_zero_address() has the same behaviour.

>  		struct sock *sk = (struct sock *)msk;
> +		u32 token = READ_ONCE(msk->token);
>  		bool remove_subflow;
>  
>  		if (!READ_ONCE(msk->fully_established) ||
> @@ -1144,6 +1145,10 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  			goto next;
>  
>  		lock_sock(sk);
> +		/* disconnected in the meantime: not for the next connection */
> +		if (!READ_ONCE(msk->fully_established) || token != msk->token)
> +			goto unlock;
> +

[Severity: Medium]
Does this goto unlock in mptcp_nl_remove_subflow_and_signal_addr() leave a
stale msk->mpc_endpoint_id on the reused socket?

It jumps over this cleanup at the end of the locked section, which was done
on a disconnected msk before this patch:

		if (msk->mpc_endpoint_id == entry->addr.id)
			msk->mpc_endpoint_id = 0;

Neither mptcp_disconnect() nor mptcp_pm_data_reset() resets this field, and
mptcp_mpc_endpoint_setup() only writes it when an endpoint matches the source
address. If the msk was disconnected while the loop waited for the lock, the
ID of the deleted endpoint can then be kept for the next connection.

If a new endpoint later gets the same ID, it is treated as ID 0, e.g. in
mptcp_pm_create_subflow_or_signal_addr():

		if (local.addr.id == msk->mpc_endpoint_id && !local.addr.port)
			local.addr.id = 0;

Removing that endpoint then sends an RM_ADDR for ID 0, and closes the initial
subflow of the new connection.

The missing reset on disconnect predates this patch, and also has an effect
without any race: a first connection from an address with an endpoint, then a
second one on the same socket from an address without an endpoint.

Would resetting mpc_endpoint_id on disconnect, e.g. in mptcp_pm_data_reset(),
cover both cases?

>  		remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);
>  		mptcp_pm_remove_announced(msk, addr, remove_subflow &&
>  					  !(entry->flags & MPTCP_PM_ADDR_FLAG_IMPLICIT));

[ ... ]

> @@ -1182,6 +1188,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
>  
>  	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
>  		struct sock *sk = (struct sock *)msk;
> +		u32 token = READ_ONCE(msk->token);
>  		struct mptcp_addr_info msk_local;
>  		struct mptcp_addr_info anno_addr;
>  		bool announced;
> @@ -1196,6 +1203,10 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
>  			goto next;
>  
>  		lock_sock(sk);
> +		/* disconnected in the meantime: not for the next connection */
> +		if (!READ_ONCE(msk->fully_established) || token != msk->token)
> +			goto unlock;
> +

[Severity: High]
Is the token check enough in mptcp_nl_remove_id_zero_address(), given that the
msk address is still read and compared before lock_sock()?

		mptcp_local_address((struct sock_common *)msk, &msk_local);
		if (!mptcp_addresses_equal(&msk_local, addr, addr->port))
			goto next;

mptcp_disconnect() doesn't reset the msk source address, and mptcp_connect()
in net/mptcp/protocol.c only updates it at the very end, after having
published the new token. During a reconnect from another address, this looks
possible:

connect() task                       PM loop
--------------                       -------
mptcp_connect()
  mptcp_token_new_connect()
    new token published
  release_sock(ssk)
  [softirq] check_fully_established()
    msk->fully_established = true
                                     token = new token
                                     msk_local = old address, it matches
                                     lock_sock() waits
  mptcp_copy_inaddrs()
    msk address = new address
msk lock released
                                     fully_established and token are OK
                                     mptcp_pm_remove_addr() for ID 0

check_fully_established() only needs the msk data lock, so it doesn't wait for
the owner of the msk socket lock.

An RM_ADDR for ID 0 is then sent on a connection that doesn't use the removed
address, and the peer closes its initial subflow. The commit message mentions
that case: "even if it is from another address".

The window is narrow, and the fastopen path is not affected at this point,
because the caller keeps the subflow lock. The last patch of the series
doesn't change this.

Could the address be read and compared again after lock_sock(), with anno_addr
derived from that value?

>  		/* Drop a possibly pending ADD_ADDR for this address. */
>  		anno_addr = msk_local;
>  		anno_addr.port = 0;
> @@ -1207,6 +1218,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
>  		mptcp_pm_rm_subflow(msk, &list);
>  		__mark_subflow_endp_available(msk, 0);
>  		spin_unlock_bh(&msk->pm.lock);
> +unlock:
>  		release_sock(sk);

[Severity: Medium]
This isn't a bug introduced by this patch, but does the userspace PM have the
same race for the removal of the ID 0?

In net/mptcp/pm_userspace.c, mptcp_pm_nl_remove_doit() looks up the msk by
token without the socket lock:

	msk = mptcp_userspace_pm_get_sock(info);
	...
	if (id_val == 0) {
		err = mptcp_userspace_pm_remove_id_zero_address(msk);
		goto out;
	}

mptcp_userspace_pm_remove_id_zero_address() then takes the lock, and only
checks that a subflow with local_id 0 exists:

	lock_sock(sk);
	mptcp_for_each_subflow(msk, subflow) {
		if (READ_ONCE(subflow->local_id) == 0) {
			has_id_0 = true;
			break;
		}
	}
	if (!has_id_0)
		goto remove_err;

If the application disconnected and established a new connection on the same
socket before the lock is acquired, this check can also pass for the new
connection. An RM_ADDR for ID 0 is then queued on a connection that was not
the requested one.

Would comparing msk->token with the requested token after lock_sock() address
this?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
