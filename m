Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249027;
	b=bBv54PrNdRLfHyBt9W+Iv+zWzJO6UMJsgPevZqubYnI5jeQf0jTp9rnp4Bewmhx54H+/
	 w4DNhfYLhVL7pcBLlxGwWiiMNqMAatdy6E00YsMC0C4pWmBYLR0IZk+O9M8SXeHiI9r8M
	 OgKgT154tVpG2ur73f/F5P8HISeTLNRHmmHF+KzWjpauMNc9yuh6vdVfW3JRwr7jzCAwK
	 qrf9Oh4EX/+kwBxxlZiBq/JZSOmkagsBDahXcW/yD/5McIW3OBwEoSdxHzf5PPWRN8Qzz
	 5IVItKlH6rCuJETt2k2yeW8UP55byrYySrmoKh9ILbdQVm0J2Ho/Zi4wTlkaNWktEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249027;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xe4cIJ4U2xE7AL54vJPzeazTZaCMUReG4HRz3PBDFNU=;
	b=2UtzBATqlnOuXppmhGnIS0XYEJ/i+Kt5yRPT/zpdJR2h81izxiAxsszEJZ1MsuaYgV7x
	 XUdEPPI+TeeT/itgLozZed2amrFaK1E3eqFEPZL7dBsZ1gctlnkc7htmBevhoiAAVnluu
	 xhZEDzxkw+3AZ/B/jhEw+Wncvzoond3c4faLsUuUVcF6DJyBoIOcoC2SM3ez5eZkpHrNW
	 MHPrr3aci7N9SNOZdWDTLHXmh4bnyhDV/NWFVilF1Utbyjj7gWOvkFmQffDkuHoY8bPtj
	 ltb7FqwMqwNCWNlpvFyk0tnJoebNU2sFX9SEiqQ+fHkotqCz7CKG092LUm4coL4NmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSUhlEqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF901606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSUhlEqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254041F008B4;
	Sat, 26 Dec 2026 01:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249027;
	bh=xe4cIJ4U2xE7AL54vJPzeazTZaCMUReG4HRz3PBDFNU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mSUhlEqLNMC7wi0k4L8DZPY/P/PHcwbx9RVFCX6EA5RETvOB3JStO8Q3L5kK5kFQM
	 Qu25p5ErpxlStMZkiJoISxFStY0MNqbyR3iK9f0l07XLY6Pql2VFTtx93AuEgohz1J
	 S7skwjIIZGrj3Jh/bcNy/ghA9GIZosK2iiC8E+pMj5Wu1+HTP4qVA7NIwmA3dPUkTW
	 vPuuulCaCSE+kdeSLv7HJllU5Aw7gPeXiKeh03lG7MhughZ2l/xD1sk+B0sqTmRjrQ
	 dOUF/zbc8LmnnKOkblWYmFxQhMjEx+JRRtSY7x7VQJFeaijB0xBTalfwE5vKozc3rC
	 m/nLeRVETQNgQ==
Subject: Re: [PATCH mptcp-next mptcp-net v9 08/19] mptcp: pm: kernel: use
 announced ID for initial addr:port
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:06 +0000
Message-ID: <179824902666.3131.15327599234949669140@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-8-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-8-b2d3d2611e5b@kernel.org>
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

- [Medium] The fix leaves a narrow race (TOCTOU) in which an MP_JOIN to
  an announced alternate port is still accepted with local ID 0.

--

mptcp: pm: kernel: use announced ID for initial addr:port

When an MP_JOIN is received on the initial address but with another port,
this commit makes the in-kernel PM use the ID this address and port have been
announced with, instead of always using ID 0. The goal is to have the
resulting subflow closed on both sides when the address is later removed.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 3ee5ee4edc9ba..17b0c8a7efa2b 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -195,6 +195,21 @@ bool mptcp_pm_announced_remove(struct mptcp_sock *msk,
>  	return ret;
>  }
>  
> +/* Return the ID announced with this specific address and port, 0 if none */
> +static u8 mptcp_pm_announced_get_id(struct mptcp_sock *msk,
> +				    const struct mptcp_addr_info *addr)
> +{
> +	struct mptcp_pm_add_addr *entry;
> +	u8 id;
> +
> +	spin_lock_bh(&msk->pm.lock);
> +	entry = mptcp_pm_announced_lookup(msk, addr);
> +	id = entry ? entry->addr.id : 0;
> +	spin_unlock_bh(&msk->pm.lock);
> +
> +	return id;
> +}
> +

[ ... ]

> @@ -1062,8 +1077,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
>  	mptcp_local_address((struct sock_common *)msk, &msk_local);
>  	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
>  	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false) &&
> -	    !mptcp_pm_is_userspace(msk))
> +	    !mptcp_pm_is_userspace(msk)) {
> +		/* Could be announced with another port, and so another ID */
> +		if (skc_local.addr.port != msk_local.port)
> +			return mptcp_pm_announced_get_id(msk, &skc_local.addr);

[Severity: Medium]
Can an MP_JOIN to an announced alternate port still be accepted with local
ID 0 if the ADD_ADDR entry is added while the SYN is being processed?

mptcp_pm_announced_get_id() returns 0 when there is no entry in anno_list,
but 0 is also the valid ID of the initial subflow. The caller,
subflow_token_join_request() in net/mptcp/subflow.c, cannot tell the two
cases apart and stores the result:

	subflow_req->local_id = local_id;

subflow_check_req() then does a second, independent lookup, in a separate
pm.lock section, to decide if this port is allowed:

	if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {

If the entry is inserted between these two lookups, it looks like the join is
accepted with the stale ID:

CPU0 (MP_JOIN SYN to addr:port2)
mptcp_pm_announced_get_id()
   no entry in anno_list, returns 0

CPU1 (PM worker, or endpoint being added)
mptcp_pm_create_subflow_or_signal_addr()
   mptcp_pm_announced_alloc()        <- addr:port2 with ID 5
   mptcp_pm_announce_addr()

CPU0
subflow_req->local_id = 0
mptcp_pm_announced_has_ssk()
   entry found, the join is accepted
mptcp_synack_options()
   opts->join_id = subflow_req->local_id;    <- 0

A SYN can reach the listener before the address is announced on this msk,
because mptcp_pm_nl_add_addr_doit() in net/mptcp/pm_kernel.c creates the
listening socket first:

	ret = mptcp_pm_nl_create_listen_socket(skb->sk, entry);
	...
	mptcp_nl_add_subflow_or_signal_addr(sock_net(skb->sk), &entry->addr);

This could be a SYN retransmitted while the endpoint is deleted and re-added,
or one from a peer which already knows the port from another connection.

When the endpoint is later removed, ID 5 would be used, and the subflow with
ID 0 would be skipped in mptcp_pm_rm_addr_or_subflow():

	if (rm_type == MPTCP_MIB_RMSUBFLOW && id != rm_id)
		continue;

The peer would also have linked this subflow to ID 0, so the RM_ADDR would
not match there either. Would the subflow then stay open on both sides, as
described in the commit message?

Could the ID lookup and the permission check be done in the same pm.lock
section? Alternatively, could "not announced" be reported as a distinct value,
so the SYN path can reject the join?

With the second option, subflow_chk_local_id() would still need the fallback
to ID 0, because an unannounced local port is normal for outgoing subflows.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
