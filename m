Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682724;
	b=XsFoTP1mRNYBwRaxbEC/vDcyxJfFEK2XaiIJfkLFeMtLKnVJeZsY+S1jGD7HnQxeZ808
	 rzhXAWyVgFHd0cV6/tDhOxG8VKcCIDP9pmK+QTpPmCDoV3e09oMukuVggz+Tuca2Yx3k6
	 hJN9OtvIBw3s3KLPK7jPyrmx53CJjC5suU0BYwMmpjj9gKLBKGmopTJ+DC6XXrglLiNXV
	 4ITVGTNJbpafkcJl1D4atpoGZ/fq1MEzuRKQywi4XLadRzsMCsU0jGxTxQsFu7nSOxI2A
	 CJu4PsKo8kNWgb4qnlRbsO5tJKYwFggyPvQxXeOUQ41mwLVJRTTnD5IIxG0daDWaGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682724;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=a5ajIt4DvKL+Pcg8RvlfeHkBSEjGhO4r2N2W1hRHnjw=;
	b=0BJ4bimfDjmzp66doeOmS9LzU8AqolV1xjZhpzACln2HNoJcK1AOaIrjQJVJ/Ev5sy3n
	 3ZfJYqjFeXNZpFecGdkoRCym4chMKsFNh49Lr2/4V+9CY8fE4vwHnz6rBCLJOTroHYZbG
	 Ny7SKO4Vl8iPyjEOYAF+aoRUpYwwUizWM/yUAcVWgp1Q3Q3fO8wprI0kHC7gLtTf+PYrV
	 XS+/cmAIRQUXOOlF8PpYCgxPyIwnVhxBErX09xilgDxt3yRZnZiCe1nIIr7xSOEdjYm+w
	 LFIGm7+f20lV8BP+WLDw2jn6MpNPiSkkkUiNPLytlCRtobBClHuv+MGsISyX0rBEnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SG6pJsLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93224606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 02:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SG6pJsLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F1C1F000DB;
	Thu, 31 Dec 2026 02:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682724;
	bh=a5ajIt4DvKL+Pcg8RvlfeHkBSEjGhO4r2N2W1hRHnjw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SG6pJsLNAzhfIWPhO46UOihtiuXLUDXQ5H6OGbcpKNsJwENL6FeKU2NEXgI0bdj1R
	 xGKs1NpG/ie4OHbjJNd03ukseYgeCJvgiyFipqXCB86HnduCz7k7R7/OHoett8Edpu
	 z75oHj2sPF9iHjTNrnbJbBa5Hlg4WAXho0qnfV5AZ9ZvIdlFFYEKmnPFTzdrx52XLN
	 mJCzADGfALN/zRzpAl0bchDUB4ZyS2TBltPoUMc0VgpiiCPleXWANN0GJsvf/PCQEn
	 DnotQ3sXNZm0xHKj4NZOZ77to9YXE/RMepuXuVfEOjUEfr9Bf3ksajewuImkzTWhUF
	 Banm8aN/oCwMQ==
Subject: Re: [PATCH mptcp-net mptcp-next v8 1/9] mptcp: pm: kernel: no endp
 used before fully estab
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 02:05:23 +0000
Message-ID: <179868272375.3131.9848433898319895767@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-1-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-1-97918e12732b@kernel.org>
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

- [Medium] In mptcp_pm_nl_add_addr_received()
  (net/mptcp/pm_kernel.c:695-703), an ADD_ADDR handled before…
- [Low] In mptcp_pm_nl_add_addr_received()
  (net/mptcp/pm_kernel.c:699-703), the comment says the not-fully-…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but in the
  C-flag case, a local endpoint with both the 'signal' and 'subflow'…
- [Medium] This problem wasn't introduced by this patch, but
  msk->pm.remote is used both for the address of a pending ADD_ADDR echo…

--

mptcp: pm: kernel: no endp used before fully estab

This commit makes the in-kernel PM only echo an ADD_ADDR received before the
connection is fully established, instead of also marking endpoints as used
while no subflows can be created. For half-closed connections, the endpoint
linked to the initial subflow is still looked at, but no other endpoints are
marked as used.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 5aa085009ecd9..28513491dc91b 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -695,8 +695,19 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
>  	remote = msk->pm.remote;
>  	mptcp_pm_announce_addr(msk, &remote, true);
>  	mptcp_pm_addr_send_ack(msk);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can the wrong
address be echoed here if a second ADD_ADDR is received while the first echo
is being sent?

msk->pm.remote holds both the address of the pending echo and the address of
the next ADD_ADDR to be handled by the worker. MPTCP_PM_ADD_ADDR_RECEIVED has
already been cleared by __mptcp_pm_kernel_worker() at this point, and pm.lock
is released before the ACK is built:

worker, handling address A
mptcp_pm_nl_add_addr_received()
  mptcp_pm_announce_addr()
    msk->pm.remote = *addr;              <- A, echo bit set
  mptcp_pm_addr_send_ack()
    mptcp_pm_send_ack()
      spin_unlock_bh(&msk->pm.lock);

softirq, receiving address B
mptcp_pm_add_addr_received()
  mptcp_pm_schedule_work(msk, MPTCP_PM_ADD_ADDR_RECEIVED)
  pm->remote = *addr;                    <- B, echo bit not checked

worker, building the ACK
mptcp_pm_add_addr_signal()
  *addr = msk->pm.remote;                <- B is echoed instead of A

The peer would then have to retransmit the ADD_ADDR for A.

> +
> +	/* Too early to create subflows: only echo this ADD_ADDR */
> +	if (!READ_ONCE(msk->fully_established)) {
> +		WRITE_ONCE(msk->pm.work_pending, true);

[Severity: Low]
This isn't a bug, but could the comment also explain the work_pending write?

The comment in mptcp_pm_nl_add_addr_received() says this branch will "only
echo this ADD_ADDR", but the branch also overrides the value computed by
mptcp_pm_kernel_init(), which can be false depending on the endpoints and
limits. The commit message doesn't mention this write either.

It looks required, because the early return skips mptcp_mpc_endpoint_setup(),
and mptcp_pm_fully_established() in net/mptcp/pm.c only schedules the deferred
work when the flag is set:

	if (READ_ONCE(pm->work_pending) &&
	    !(pm->status & BIT(MPTCP_PM_ALREADY_ESTABLISHED)))
		mptcp_pm_schedule_work(msk, MPTCP_PM_ESTABLISHED);

Without the write, mpc_endpoint_id would not be set, and the MP_PRIO for a
backup endpoint would not be sent.

"Too early" also doesn't describe the fallback case. A later patch in the
series, "mptcp: no longer fully_established after a fallback", changes the
comment to "Too early, or after a fallback: only echo this ADD_ADDR". The
work_pending write is still not explained there. After a fallback,
mptcp_established_options() in net/mptcp/options.c returns early, so the echo
is not written either.

Would something like this work?

	/* Too early, or after a fallback: no subflows can be created. Set
	 * work_pending to have the endpoint linked to the initial subflow
	 * looked at once fully established.
	 */

> +		return;
> +	}

[Severity: Medium]
Is the announced address lost when mptcp_pm_nl_add_addr_received() returns
here before msk->fully_established is set?

The echo has been queued, and __mptcp_pm_kernel_worker() cleared
MPTCP_PM_ADD_ADDR_RECEIVED before calling this function. Nothing seems to
record that this address still has to be used once the connection is fully
established.

The commit message says:

    The endpoints are looked at later, once the connection is
    fully established, or when receiving another ADD_ADDR for the 'subflow'
    ones in the C-flag case.

Will there be another ADD_ADDR if the peer has a single address to announce?
On a Linux peer, receiving the echo stops the retransmissions:

mptcp_pm_add_addr_echoed()
  mptcp_pm_announced_del_timer()

The work done later at establishment doesn't appear to make up for it in the
C-flag case, because mptcp_pm_create_subflow_or_signal_addr() skips the
subflow creation:

	if (mptcp_pm_add_addr_c_flag_case(msk))
		goto exit;

For example, the server sets the C-flag, the client has 'subflow' endpoints
and the default ADD_ADDR limit of 0, and the server's first data packet is
lost or reordered, so that its only ADD_ADDR arrives first. Would the client
then stay without additional subflows for the lifetime of the connection?

The address was already lost before this patch, as __mptcp_subflow_connect()
failed after the echo was sent. But a single ADD_ADDR sent right after the
3WHS looks like the case that commit 4b1ff850e0c1 ("mptcp: pm: in-kernel:
usable client side with C-flag") was written to support.

Could the ADD_ADDR event be kept pending in this branch, to be handled once
the connection is fully established? Another option might be to not echo it at
this point, so that the peer retransmits it.

> +
>  	mptcp_mpc_endpoint_setup(msk);
>  
> +	/* No subflows can be created: don't mark endpoints as used */
> +	if (!mptcp_is_fully_established(sk))
> +		return;
> +

[Severity: Medium]
This isn't a bug introduced by this patch, but can an endpoint still be marked
as used without creating a subflow in the C-flag case, when it has both the
'signal' and 'subflow' flags?

At establishment, mptcp_pm_create_subflow_or_signal_addr() in
net/mptcp/pm_kernel.c announces such an endpoint, takes the C-flag exit, and
increments local_addr_used:

	if (mptcp_pm_add_addr_c_flag_case(msk))
		goto exit;
	[ ... ]
exit:
	[ ... ]
	if (signal_and_subflow && local.addr.id)
		msk->pm.local_addr_used++;

mptcp_pm_add_addr_c_flag_case() requires local_addr_used to be 0, so it is
false from then on. With the default ADD_ADDR limit of 0, accept_addr is false
as well, and mptcp_pm_add_addr_received() only echoes the next ADD_ADDR.

If the client also has a 'subflow'-only endpoint, and neither endpoint is
linked to the initial subflow, does that second endpoint stay unused even
though it is still available?

When the local announcement is later echoed, the next PM pass also seems to
mark this remaining endpoint as used, while fill_remote_addr() returns 0
because joins to ID 0 are denied:

	if (deny_id0)
		return 0;

>  	if (has_subflow_daddr(msk, &remote))
>  		return;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b%40kernel.org
