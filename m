Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797365;
	b=BesNvk0b8vmibCqre6A45ByigRXTUeowxC1iJLgLYaXFsjcPFdOEiPg/2/MdJ4OFOMnH
	 UBa+/IPS22QKA10ShlGSA0qq/lLmLKFyWaHnS5Y9gaqT8ndCeO5F5KpUoJPI5Ux8B9p3p
	 jrniIccraIyYeiKFNJLXo60wizEBtPAbb6ZhX43lXoHe5QIMt5gzlUAYcWpEx2q7gxOkb
	 jcSFJIUb8xyQoZ2wAvHm1RNOs9ZO9cv/fSe+uzaix751sQ36+zbAASLXmEpk4eBUkcMUd
	 9qaQYC8pS7/8cLpvklzX9m5Obm427fREKTxHwJ53ZeH2AXUI/9RF1dp3DX3f0ECyp0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797365;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pFPZ+FCOqrY0JrhHr4vSrqDE/9xRTCl59UnrhlJtFNc=;
	b=anXMemw0zVGIH+B8lkt4zS93XIUG5vTNJ9zXpWRq1JF7p1TZlHkXskHMhhFyYxpX0XIj
	 m9zvcKsQkUx4KntE8yn3goSKbaS2hTOYbm4/ZKpTb+g/HhPBKeB4oLc5EoRaEJpC0n0Rq
	 TCTMETfB0em5fZPYY34JrcxQRJd5DMvRlETkUjNTkOQ/qGL+RfNmSgiSv7yjqRGILzoSa
	 AtnL4NUOOPfntoyOjYCysfdzPvvA8iLCn1sTzSjVEesIW8Oc8zDBtqqOpWgRc/4J7hyoM
	 1ywt2eCGLcrtjDI8kF6VcBzUkXIfuaOxYe7dOBg9NDtnVaW0ShTnwrz72ZD16kgFIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIdOVyJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6F5606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIdOVyJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38471F000C4;
	Fri,  1 Jan 2027 09:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797364;
	bh=pFPZ+FCOqrY0JrhHr4vSrqDE/9xRTCl59UnrhlJtFNc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bIdOVyJUopjGgSxMy246fzk9vqd/sZi1bZ0J+7H7QWPctCjh5B3TsmpVyCYYhPHoB
	 LOhTkT27OSTFH4/DChMq7WKDcEMPS++ytL+HfbXxRsPtZJ3nIh7wrkzx/xf6/XS9GM
	 /HgtqJhzevjs1WwrGKVtDpVUVOuah8h9QYcBC/iH9NySsqTr1J9HAfEBFIZCL/ZCIk
	 YUni1vvMIO0rYKKpx8O4ZUrFbo9H81xsPY/cvsWrpcebGWHbzdKpJMwdJ5aLdoMHWa
	 h1nv5/ue/0HBZxaQrlnxHGh9+WjSgMLwMvWZvI7l4tZ35kMoMETLP+4c8JV8VfvnkK
	 EoukV41tmhsKg==
Subject: Re: [PATCH mptcp-net mptcp-next v9 01/13] mptcp: pm: kernel: fix
 ADD_ADDR before fully estab
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:04 +0000
Message-ID: <179879736425.3131.17778174908741271972@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-1-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-1-1d4dd1835388@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] While an ADD_ADDR is deferred by __mptcp_pm_kernel_worker(), its
  address is only stored in msk->pm.remote, which is also the buffer for…
- [Medium] __mptcp_pm_kernel_worker() now keeps
  MPTCP_PM_ADD_ADDR_RECEIVED pending until the connection is fully…
- [Medium] The deferred ADD_ADDR relies on pm->work_pending still being
  true when mptcp_pm_fully_established() runs, but other paths can clear…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_add_addr_received() can exceed limit_extra_subflows,…
- [Medium] This problem wasn't introduced by this patch, but handling an
  ADD_ADDR before the 'established' event can prevent an endpoint with…

--

mptcp: pm: kernel: fix ADD_ADDR before fully estab

This commit makes the in-kernel PM keep a received ADD_ADDR pending until the
connection is fully established, and only then echo it and use it to create
subflows. For half-closed connections, the ADD_ADDR is still echoed and the
endpoint linked to the initial subflow is still looked at, but no other
endpoints are marked as used.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 15c15718e9821..8cb5c7771eceb 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -699,6 +699,10 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
>  	mptcp_pm_addr_send_ack(msk);
>  	mptcp_mpc_endpoint_setup(msk);
>  
> +	/* No subflows can be created: don't mark endpoints as used */
> +	if (!mptcp_is_fully_established(sk))
> +		return;
> +
>  	if (has_subflow_daddr(msk, &remote))
>  		return;
>  

[Severity: Medium]
This is a pre-existing issue, but can mptcp_pm_nl_add_addr_received() in
net/mptcp/pm_kernel.c exceed limit_extra_subflows here? The remaining capacity
is not checked before a subflow is created.

For example, with limit_extra_subflows set to 1, limit_add_addr_accepted set
to at least 1, no fullmesh or laminar endpoints, and an accepted ADD_ADDR
still pending, an incoming MP_JOIN can take the last slot before the PM worker
runs:

net/mptcp/pm.c:mptcp_pm_allow_new_subflow() {
    ...
		if (ret && ++pm->extra_subflows == limit_extra_subflows)
			WRITE_ONCE(pm->accept_subflow, false);
    ...
}

This changes accept_subflow, but not accept_addr or the pending ADD_ADDR. The
worker then reaches fill_local_address_any(), which does not look at the
limit:

	msk->pm.extra_subflows++;

	return 1;

extra_subflows is now 2, and __mptcp_subflow_connect() starts one more
subflow. The limit is only compared after the connection attempts.

Could fill_local_addresses_vec() return 0 when extra_subflows has already
reached the limit?

> @@ -1633,8 +1637,13 @@ void __mptcp_pm_kernel_worker(struct mptcp_sock *msk)
>  	struct mptcp_pm_data *pm = &msk->pm;
>  
>  	if (pm->status & BIT(MPTCP_PM_ADD_ADDR_RECEIVED)) {
> -		pm->status &= ~BIT(MPTCP_PM_ADD_ADDR_RECEIVED);
> -		mptcp_pm_nl_add_addr_received(msk);
> +		if (READ_ONCE(msk->fully_established)) {
> +			pm->status &= ~BIT(MPTCP_PM_ADD_ADDR_RECEIVED);
> +			mptcp_pm_nl_add_addr_received(msk);
> +		} else {
> +			/* No subflows possible yet: once fully established */
> +			WRITE_ONCE(pm->work_pending, true);
> +		}

[Severity: High]
Can the deferred address be replaced by one that was refused by policy?

While __mptcp_pm_kernel_worker() in net/mptcp/pm_kernel.c keeps
MPTCP_PM_ADD_ADDR_RECEIVED set, the address is only stored in msk->pm.remote,
which is also the buffer used for outgoing echoes.

If another ADD_ADDR is refused, the echo-only branch is taken without checking
whether MPTCP_PM_ADD_ADDR_RECEIVED is pending:

net/mptcp/pm.c:mptcp_pm_add_addr_received() {
    ...
	} else if ((addr->id == 0 && !mptcp_pm_is_init_remote_addr(msk, addr)) ||
		   (addr->id > 0 && !READ_ONCE(pm->accept_addr) &&
		    !mptcp_pm_add_addr_c_flag_case(msk))) {
		mptcp_pm_announce_addr(msk, addr, true);
		mptcp_pm_add_addr_send_ack(msk);
	} else if (mptcp_pm_schedule_work(msk, MPTCP_PM_ADD_ADDR_RECEIVED)) {
		pm->remote = *addr;
    ...
}

mptcp_pm_announce_addr() only checks the echo bit, which is clear because the
deferred ADD_ADDR has not been echoed yet, and then does:

	if (echo) {
		msk->pm.remote = *addr;

With the default limits, where accept_addr is false, could a peer do this?

  - Complete the MP_CAPABLE handshake, then only send out-of-order packets, so
    msk->fully_established stays false.

  - Send an ADD_ADDR with id 0 and the initial remote address. It is accepted
    regardless of accept_addr, and the new else branch keeps it pending.

  - Send an ADD_ADDR with id 5 and address X. It is refused, but
    msk->pm.remote is now X.

  - Send an in-order DATA_ACK, so the connection becomes fully established and
    the worker is scheduled.

mptcp_pm_nl_add_addr_received() then reads X from msk->pm.remote, echoes it
again and connects to it, without repeating the accept policy or id 0 checks.
fill_local_address_any() does not check the subflow limit either.

In that case, the peer chooses the destination address and port of the MP_JOIN
SYN, even with limit_add_addr_accepted or limit_extra_subflows set to 0. The
address that was deferred is lost.

The window already existed before this patch, but it was limited to the time
needed for the scheduled worker to run, and no subflow could be created before
the connection was fully established. Its duration is now controlled by the
peer.

The v9 changelog has this note:

    another ADD_ADDR received while this one is pending is dropped

Is that only true for the last else branch of mptcp_pm_add_addr_received(),
and not for the echo-only one?

Would it be possible to store the deferred address separately, or to avoid
overwriting pm.remote while MPTCP_PM_ADD_ADDR_RECEIVED is set?

[Severity: Medium]
What happens in __mptcp_pm_kernel_worker() in net/mptcp/pm_kernel.c if an
RM_ADDR for the same ID is received while the ADD_ADDR is deferred by this
else branch?

mptcp_pm_worker() handles the RM_ADDR first, via this call chain:

  mptcp_pm_rm_addr_recv()->mptcp_pm_rm_addr_or_subflow()

That only looks at existing subflows. None of them has this remote_id yet, so
removed stays false and nothing is cancelled:

net/mptcp/pm.c:mptcp_pm_rm_addr_or_subflow() {
    ...
			if (removed && mptcp_pm_is_kernel(msk))
				mptcp_pm_nl_rm_addr(msk, rm_id);
    ...
}

The removed IDs are not compared with the deferred pm->remote.id. Once the
connection is fully established, mptcp_pm_nl_add_addr_received() echoes the
withdrawn address and tries to join it.

If __mptcp_subflow_connect() returns 0, which includes the -EINPROGRESS case,
the withdrawn address is accounted:

		if (remote.id)
			msk->pm.add_addr_accepted++;
		if (msk->pm.add_addr_accepted >= limit_add_addr_accepted ||
		    msk->pm.extra_subflows >= limit_extra_subflows)
			WRITE_ONCE(msk->pm.accept_addr, false);

In the C-flag case, fill_local_addresses_vec_c_flag() also marks the 'subflow'
endpoints as used and increments local_addr_used.

Nothing restores these when the join fails, because the peer has already sent
its RM_ADDR. With limit_add_addr_accepted set to 1, or in the C-flag case, can
the next valid ADD_ADDR then be echoed but never used, similar to what the
commit message describes?

The v9 changelog says that an address removed that early:

    is rare, and only causes a useless MP_JOIN.

Is this accurate, given the accounting above? This note is also below the ---
line, so it will not be in the git history.

Could the pending ADD_ADDR be cleared when its ID is in the received RM_ADDR
list?

[Severity: Medium]
Is setting work_pending in __mptcp_pm_kernel_worker() in
net/mptcp/pm_kernel.c enough to guarantee that the deferred ADD_ADDR is
handled later?

Other paths can clear this flag without looking at the pending
MPTCP_PM_ADD_ADDR_RECEIVED bit:

net/mptcp/pm_kernel.c:mptcp_pm_nl_check_work_pending() {
    ...
		WRITE_ONCE(msk->pm.work_pending, false);
		return false;
    ...
}

check_fully_established() makes msk->fully_established visible before
mptcp_pm_fully_established() takes pm.lock. Can a Netlink endpoint addition
run in between?

CPU1 (softirq)
check_fully_established()
   __mptcp_subflow_fully_established()
      WRITE_ONCE(msk->fully_established, true);

CPU2 (Netlink)
mptcp_nl_add_subflow_or_signal_addr()
   mptcp_pm_create_subflow_or_signal_addr()
      mptcp_pm_nl_check_work_pending()
         WRITE_ONCE(msk->pm.work_pending, false);

CPU1
mptcp_pm_fully_established()
   work_pending is false: no work is scheduled
   pm->status |= BIT(MPTCP_PM_ALREADY_ESTABLISHED);

CPU2 clears the flag when no endpoint is left to use, or when the subflow
limit is reached. One example is adding an endpoint with the address of the
initial subflow, without the backup flag, when there are no other endpoints.

The notification on CPU1 is only served once, so the ADD_ADDR would stay
pending, neither echoed nor used, until an unrelated event runs
mptcp_worker().

Retransmissions from the peer do not seem to help, because
mptcp_pm_schedule_work() does not queue the work when the bit is already set:

	if (msk->pm.status & BIT(new_status))
		return false;

Could mptcp_pm_fully_established() check the pending
MPTCP_PM_ADD_ADDR_RECEIVED bit under pm.lock, rather than relying on
work_pending?

>  	}
>  	if (pm->status & BIT(MPTCP_PM_ESTABLISHED)) {
>  		pm->status &= ~BIT(MPTCP_PM_ESTABLISHED);

[Severity: Medium]
This isn't a bug introduced by this patch, but can handling the ADD_ADDR
before the MPTCP_PM_ESTABLISHED event in __mptcp_pm_kernel_worker() in
net/mptcp/pm_kernel.c prevent an endpoint with both the 'signal' and 'subflow'
flags from being announced?

This is for the C-flag case with the default limits, no fullmesh or laminar
endpoints, and both status bits set when the worker runs.

fill_local_addresses_vec_c_flag() first selects this endpoint because of its
'subflow' flag, and clears its availability bit:

		__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);

mptcp_pm_nl_fully_established() then calls
mptcp_pm_create_subflow_or_signal_addr(), where select_signal_address() skips
the endpoint:

		if (!test_bit(entry->addr.id, msk->pm.id_avail_bitmap))
			continue;

The endpoint is used to create a subflow, but is its address then never
announced to the peer on this connection?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
